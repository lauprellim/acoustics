#!/usr/bin/env bash
# PHYS 170 collector provisioning, v0.1. Run locally with sudo on a fresh Zero.
set -euo pipefail

fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
usage() { printf 'Usage: sudo %s 00|01|02|03\n' "$0"; }

[[ $# == 1 ]] || { usage >&2; exit 2; }
case "$1" in 00|01|02|03) number=$1 ;; *) usage >&2; exit 2 ;; esac
[[ $EUID == 0 ]] || fail 'Run with sudo.'
name="acoustics-${number}"
expected_ip="192.168.1.$((101 + 10#$number))"
root_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
manifest="$root_dir/setup/packages-collector.txt"
chrony_template="$root_dir/config/chrony/collector.conf"
private='miller-office-2.4g'

# Guard against accidentally running on the coordinator or a different collector.
[[ -r /proc/device-tree/model ]] || fail 'Cannot identify Raspberry Pi hardware.'
model=$(tr -d '\000' < /proc/device-tree/model)
[[ $model == *'Raspberry Pi Zero 2 W'* ]] || fail "Wrong hardware: $model"
[[ $(hostnamectl --static) == "$name" ]] || fail "Set hostname to $name before running."
id "$name" >/dev/null 2>&1 || fail "Create the $name user during OS setup."
# shellcheck disable=SC1091
. /etc/os-release
[[ ${VERSION_CODENAME:-} == trixie ]] || fail 'Expected Debian Trixie.'
[[ $(dpkg --print-architecture) == arm64 ]] || fail 'Expected arm64 OS.'
[[ -r $manifest && -r $chrony_template ]] || fail 'Manifest or Chrony template missing.'
command -v nmcli >/dev/null || fail 'NetworkManager not available.'

# Do not create credential-bearing profiles or switch the active network.
# Require one existing office profile; reject duplicate profile names.
mapfile -t office_uuids < <(nmcli -g connection.uuid connection show id "$private" 2>/dev/null || true)
[[ ${#office_uuids[@]} == 1 && -n ${office_uuids[0]} ]] || fail "Create one Wi-Fi profile named $private first."
[[ $(nmcli -g connection.type connection show uuid "${office_uuids[0]}") == 802-11-wireless ]] || fail 'Office profile is not Wi-Fi.'
[[ $(nmcli -g ipv4.method connection show uuid "${office_uuids[0]}") == auto ]] || fail 'Office profile must use DHCP (ipv4.method auto).'

printf 'Provisioning %s (%s), expected DHCP reservation %s\n' "$name" "$model" "$expected_ip"
printf 'Installing packages; internet access and a reasonably correct date are required.\n'
mapfile -t packages < <(awk 'NF && $1 !~ /^#/ {print $1}' "$manifest")
[[ ${#packages[@]} -gt 0 ]] || fail 'Package manifest is empty.'
apt-get -o APT::Update::Error-Mode=any update
apt-get install -y "${packages[@]}"

timedatectl set-timezone America/New_York
systemctl enable --now ssh.service

# Change saved connection policy only. No disconnect/reconnect is performed.
nmcli connection modify uuid "${office_uuids[0]}" \
    connection.autoconnect yes connection.autoconnect-priority 100
for profile in DuqNet netplan-wlan0-DuqNet; do
    if uuid=$(nmcli -g connection.uuid connection show id "$profile" 2>/dev/null) && [[ -n $uuid ]]; then
        nmcli connection modify uuid "$uuid" connection.autoconnect no
    fi
done

# Validate the proposed Chrony configuration before replacing anything.
chronyd -p -f "$chrony_template" >/dev/null
chrony_conf=/etc/chrony/chrony.conf
backup=/etc/chrony/chrony.conf.pre-acoustics
if [[ ! -e $backup ]]; then
    cp -a -- "$chrony_conf" "$backup"
fi
changed=0
if ! cmp -s "$chrony_template" "$chrony_conf"; then
    install -m 0644 -o root -g root "$chrony_template" "$chrony_conf"
    changed=1
fi
systemctl enable chrony.service
if (( changed )) || ! systemctl is-active --quiet chrony.service; then
    systemctl restart chrony.service
fi
systemctl is-active --quiet chrony.service || fail 'Chrony not running.'

# Create directories as the collector user, not root.
home_dir=$(getent passwd "$name" | cut -d: -f6)
[[ -n $home_dir && -d $home_dir ]] || fail 'Collector home directory not found.'
for dir in scripts recordings logs projects; do
    if [[ ! -d "$home_dir/$dir" ]]; then
        install -d -m 0750 -o "$name" -g "$(id -gn "$name")" "$home_dir/$dir"
    fi
done

printf '\n=== Provisioning summary ===\n'
hostnamectl --static
ip -br -4 addr
nmcli -f NAME,TYPE,DEVICE,AUTOCONNECT,AUTOCONNECT-PRIORITY connection show
printf '\nChrony sources (coordinator may be unreachable on DuqNet):\n'
chronyc -n sources || true
printf '\nExpected office IP: %s\n' "$expected_ip"
printf 'WLAN MAC for the router reservation: '
cat /sys/class/net/wlan0/address
printf '\nNext: switch to the office network from the local console; verify IP, SSH and Chrony.\n'
