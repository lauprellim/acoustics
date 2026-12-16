#!/usr/bin/env bash
# PHYS 170 collector bootstrap v0.1 -- Raspberry Pi OS Lite 64-bit (Trixie).
# Run at the physical console, before configure-collector.sh. No APT downloads.
set -euo pipefail

fail() { printf 'ERROR: %s\n' "$*" >&2; exit 1; }
usage() {
    cat <<USAGE
Usage: sudo $0 00|01|02|03 [options]
  --set-time 'YYYY-MM-DD HH:MM:SS'  Set initial local time (America/New_York)
  --duqnet-ca FILE                  Create DuqNet using a CTS-approved CA
  --duqnet-unverified               Explicitly opt in to the temporary insecure
                                    DuqNet profile (not recommended)
  --identity USER                   DuqNet login; otherwise prompt if needed
  --help                            Show this help
Default: configure private Wi-Fi only; do not alter an existing DuqNet profile.
USAGE
}

[[ $# -gt 0 ]] || { usage >&2; exit 2; }
[[ $1 != --help ]] || { usage; exit 0; }
case "$1" in 00|01|02|03) number=$1 ;; *) usage >&2; exit 2 ;; esac
shift
name="acoustics-${number}"
expected_ip="192.168.1.$((101 + 10#$number))"
private='miller-office-2.4g'
mode=none
ca_file=''
identity=''
initial_time=''
while (( $# )); do
    case "$1" in
        --set-time) [[ $# -ge 2 ]] || fail 'Missing date/time.'; initial_time=$2; shift 2 ;;
        --identity) [[ $# -ge 2 ]] || fail 'Missing identity.'; identity=$2; shift 2 ;;
        --duqnet-ca)
            [[ $# -ge 2 && $mode == none ]] || fail 'Specify exactly one DuqNet mode.'
            mode=verified; ca_file=$2; shift 2 ;;
        --duqnet-unverified)
            [[ $mode == none ]] || fail 'Specify exactly one DuqNet mode.'
            mode=unverified; shift ;;
        --help) usage; exit 0 ;;
        *) fail "Unknown argument: $1" ;;
    esac
done
[[ $EUID == 0 ]] || fail 'Run with sudo.'
[[ -z ${SSH_CONNECTION:-} && -z ${SSH_TTY:-} ]] || fail 'Use a local keyboard and screen.'
[[ -t 0 ]] || fail 'An interactive terminal is required.'
[[ -r /proc/device-tree/model ]] || fail 'Cannot identify Raspberry Pi hardware.'
model=$(tr -d '\000' < /proc/device-tree/model)
[[ $model == *'Raspberry Pi Zero 2 W'* ]] || fail "Wrong hardware: $model"
. /etc/os-release
[[ ${VERSION_CODENAME:-} == trixie ]] || fail 'Expected Debian Trixie.'
[[ $(dpkg --print-architecture) == arm64 ]] || fail 'Expected arm64 OS.'
id "$name" >/dev/null 2>&1 || fail "Create the $name login user during OS setup; this script will not rename users."
old_host=$(hostnamectl --static)
[[ $old_host == raspberrypi || $old_host == "$name" ]] || fail "Unexpected hostname $old_host; refusing to rename another machine."
for cmd in nmcli raspi-config rfkill python3; do
    command -v "$cmd" >/dev/null || fail "Required command missing: $cmd"
done
[[ -e /sys/class/net/wlan0 ]] || fail 'wlan0 not found.'
if [[ $mode == verified ]]; then
    [[ -f $ca_file && -r $ca_file ]] || fail 'CA certificate file not readable.'
fi
if [[ -n $initial_time ]]; then
    [[ $initial_time =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\ [0-9]{2}:[0-9]{2}:[0-9]{2}$ ]] || fail 'Use YYYY-MM-DD HH:MM:SS.'
    date -d "$initial_time" >/dev/null || fail 'Invalid date/time.'
    ! systemctl is-active --quiet chrony.service || fail 'Chrony is already running; do not reset time with bootstrap.'
fi

# Names in this project contain no colon or backslash. Detect duplicates.
profile_uuid() {
    local profile=$1 output
    local -a matches
    output=$(nmcli -t -f NAME,UUID connection show) || return 1
    mapfile -t matches < <(printf '%s\n' "$output" | awk -F: -v n="$profile" '$1 == n {print $2}')
    if (( ${#matches[@]} > 1 )); then
        printf 'ERROR: Duplicate connection profile: %s\n' "$profile" >&2
        return 1
    fi
    printf '%s' "${matches[0]:-}"
}
check_wifi() {
    local uuid=$1 ssid=$2
    [[ $(nmcli -g connection.type connection show uuid "$uuid") == 802-11-wireless ]] || fail "$ssid is not a Wi-Fi profile."
    [[ $(nmcli -g 802-11-wireless.ssid connection show uuid "$uuid") == "$ssid" ]] || fail "Unexpected SSID for $ssid."
    [[ $(nmcli -g ipv4.method connection show uuid "$uuid") == auto ]] || fail "$ssid must use DHCP."
}

office_uuid=$(profile_uuid "$private") || fail 'Cannot identify office profile.'
duq_uuid=$(profile_uuid DuqNet) || fail 'Cannot identify DuqNet profile.'
netplan_uuid=$(profile_uuid netplan-wlan0-DuqNet) || fail 'Cannot identify Netplan profile.'
[[ -z $office_uuid ]] || check_wifi "$office_uuid" "$private"
[[ -z $duq_uuid ]] || check_wifi "$duq_uuid" DuqNet
if [[ $mode != none && -n $duq_uuid ]]; then
    fail 'DuqNet already exists. Existing authentication settings are preserved; review or edit that profile manually.'
fi
if [[ $mode != none && -z $identity ]]; then
    read -r -p 'DuqNet username: ' identity
    [[ -n $identity ]] || fail 'DuqNet username is required.'
fi
if [[ $mode == unverified ]]; then
    printf '\nWARNING: Without a trusted CA, an impersonating access point may steal\nyour university credentials. This is a temporary workaround, not secure\nauthentication. Obtain the correct CA from CTS instead.\n' >&2
    read -r -p 'Type UNVERIFIED to create this profile anyway: ' answer
    [[ $answer == UNVERIFIED ]] || fail 'Unverified profile not approved.'
fi

printf '\n=== Bootstrapping %s ===\n' "$name"
# Update the local host mapping, retaining unrelated entries and aliases.
# Keep the original backup only once, and avoid changing it on reruns.
if [[ ! -e /etc/hosts.pre-acoustics ]]; then
    cp -a /etc/hosts /etc/hosts.pre-acoustics
fi
python3 - "$old_host" "$name" <<'PY'
from pathlib import Path
import sys
old, new = sys.argv[1:]
p = Path('/etc/hosts')
original = p.read_text()
lines = original.splitlines()
found = False
for i, line in enumerate(lines):
    body, sep, comment = line.partition('#')
    fields = body.split()
    if not fields or fields[0] != '127.0.1.1':
        continue
    found = True
    aliases = [a for a in fields[1:] if a not in (old, 'raspberrypi', new)]
    lines[i] = '\t'.join(['127.0.1.1', new, *aliases]) + ((' #' + comment) if sep else '')
if not found:
    lines.append(f'127.0.1.1\t{new}')
updated = '\n'.join(lines) + '\n'
if updated != original:
    p.write_text(updated)
PY
if [[ $old_host != "$name" ]]; then
    hostnamectl set-hostname "$name"
fi
timedatectl set-timezone America/New_York
if [[ -n $initial_time ]]; then
    timedatectl set-ntp false
    timedatectl set-time "$initial_time"
    if [[ -f /var/lib/systemd/timesync/clock ]]; then
        touch /var/lib/systemd/timesync/clock
    fi
fi

raspi-config nonint do_wifi_country US
rfkill unblock wifi
nmcli radio wifi on
# Give the radio time to become available on a freshly booted board.
for (( i=0; i<15; i++ )); do
    state=$(nmcli -g GENERAL.STATE device show wlan0)
    [[ $state != 20* && $state != 10* ]] && break
    sleep 1
done
[[ $state != 20* && $state != 10* ]] || fail 'wlan0 still unavailable or unmanaged.'

if [[ -z $office_uuid ]]; then
    printf '\nJoining %s; enter the Wi-Fi password when prompted.\n' "$private"
    nmcli --ask --wait 45 device wifi connect "$private" ifname wlan0 name "$private"
    office_uuid=$(profile_uuid "$private") || fail 'Cannot identify new office profile.'
    [[ -n $office_uuid ]] || fail 'Office profile not created.'
fi
check_wifi "$office_uuid" "$private"
nmcli connection modify uuid "$office_uuid" connection.autoconnect yes connection.autoconnect-priority 100
# Do not delete old profiles; prevent known DuqNet profiles taking precedence.
for uuid in "$duq_uuid" "$netplan_uuid"; do
    [[ -z $uuid ]] || nmcli connection modify uuid "$uuid" connection.autoconnect no
done
if [[ $(nmcli -g GENERAL.CONNECTION device show wlan0) != "$private" ]]; then
    nmcli --ask --wait 45 connection up uuid "$office_uuid" ifname wlan0
fi

if [[ $mode != none ]]; then
    ca_path=''
    if [[ $mode == verified ]]; then
        # Copy public CA to a persistent path, not the removable USB stick.
        ca_path=/etc/NetworkManager/certs/duqnet-ca.pem
        install -d -m 0755 /etc/NetworkManager/certs
        install -m 0644 -- "$ca_file" "$ca_path"
    fi
    nmcli connection add type wifi ifname wlan0 con-name DuqNet ssid DuqNet \
        ipv4.method auto wifi-sec.key-mgmt wpa-eap \
        802-1x.eap peap 802-1x.phase2-auth mschapv2 \
        802-1x.identity "$identity" 802-1x.system-ca-certs no \
        802-1x.ca-cert "$ca_path" 802-1x.domain-suffix-match duq.edu \
        802-1x.password-flags 2 connection.autoconnect no
    # Do not activate DuqNet; the operator switches only when ready for APT.
fi

printf '\n=== Bootstrap summary ===\n'
hostnamectl --static
printf 'Login user: %s\n' "$name"
ip -br -4 addr
nmcli -f NAME,TYPE,DEVICE,AUTOCONNECT,AUTOCONNECT-PRIORITY connection show
timedatectl
printf '\nExpected DHCP reservation: %s\n' "$expected_ip"
printf 'Current WLAN MAC: '
cat /sys/class/net/wlan0/address
printf '\nReserve the address on the router; the script does not set a static IP.\n'
printf 'Before APT, check the date and switch to an internet-capable network locally.\n'
if [[ $mode != none || -n $duq_uuid ]]; then
    printf 'If DuqNet is approved for use: sudo nmcli --ask con up DuqNet\n'
fi
printf 'Next: sudo ./setup/configure-collector.sh %s (from the repository root)\n' "$number"
