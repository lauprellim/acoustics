# PHYS 170 — Collector provisioning (v0.1)

This is a first-pass reproducible setup for Raspberry Pi Zero 2 W collectors
running Raspberry Pi OS Lite 64-bit (Debian 13 Trixie). It is not a disk image or
a pinned package lockfile. The script has passed a Bash syntax check but has
not yet been run on a physical Pi. Test on acoustics-01 before wider rollout.

## Identity and addresses

| Collector | Hostname and login username | Router DHCP reservation |
|---|---|---|
| 00 | acoustics-00 | 192.168.1.101 |
| 01 | acoustics-01 | 192.168.1.102 |
| 02 | acoustics-02 | 192.168.1.103 |
| 03 | acoustics-03 | 192.168.1.104 |

Coordinator: acoustics-gen, 192.168.1.100. Do not run this script there.

## Bootstrap manually

1. Write a fresh Raspberry Pi OS Lite (64-bit) image using Raspberry Pi Imager.
   Set the unique hostname and login username, enable SSH if desired, set locale
   and Wi-Fi country. Use a fresh image so that host keys and machine IDs are unique.
2. Boot with a local screen and keyboard. Create the saved private network profile
   named `miller-office-2.4g` using `sudo nmcli --ask dev wifi connect miller-office-2.4g`
   (if not already present); leave it using DHCP. Set up DuqNet separately with the
   institution's approved certificate validation and credentials. Do not commit
   credentials to Git. Obtain a reasonably correct system time and connect to an
   internet-capable network before running APT.
3. Copy these files into the existing acoustics repository, preserving the
   `setup/` and `config/chrony/` paths. Transfer the repository/files to the collector
   using USB or SCP before switching networks if necessary. From the repository root:

   ```sh
   sudo ./setup/configure-collector.sh 01
   ```

   The script verifies identity and OS, installs the package list, sets timezone,
   enables SSH, adjusts known saved Wi-Fi profiles (without switching them), installs
   a dedicated Chrony client configuration, and creates basic working directories.
   The original Chrony file is backed up once to `/etc/chrony/chrony.conf.pre-acoustics`.
   The script deliberately replaces the active main Chrony configuration to exclude
   alternate NTP sources and included files. Review that choice against acoustics-00
   before applying to an existing installation. No audio HAT configuration is done.
   It can be rerun, but do not run it during measurements. APT may install newer
   versions; subsequent package updates are not rolled back automatically.

## Finish and verify

1. At the local console, switch to the private network:
   `sudo nmcli con up miller-office-2.4g`.
2. Add the reported WLAN MAC to the router's DHCP reservations. Reconnect locally
   if needed. The script does not configure the router. Check `ip -br -4 addr`.
3. Confirm the SSH host-key fingerprint locally (`ssh-keygen -lf /etc/ssh/ssh_host_ed25519_key.pub`)
   and install your Mac's public key using `ssh-copy-id -i ~/.ssh/id_ed25519.pub acoustics-01@192.168.1.102`.
   If ssh-copy-id is not installed on the Mac, copy the public key to authorized_keys
   manually. Do not copy private keys. Later authorize the coordinator separately.
4. On the collector run `chronyc -n sources -v`, `chronyc tracking`, and
   `chronyc sourcestats -v`. Expect 192.168.1.100 to become the selected source (`^*`),
   normally stratum 11 when the coordinator is in local stratum 10 mode. Check the
   actual date and time as well as convergence. If needed after verifying the
   coordinator's time, run `sudo chronyc online` and `sudo chronyc burst 4/4`.
   If a large remaining clock correction persists before any experiments, use
   `sudo chronyc makestep` after a valid update, not during data acquisition.
5. On the coordinator, `sudo chronyc clients` should list the new collector.
6. Reboot the collector and verify Wi-Fi, its reserved address, SSH, and NTP.
   With Netplan-generated Wi-Fi profiles, also confirm the autoconnect settings
   persisted. Run the existing inventory.sh and compare with acoustics-00.

## Deliberately deferred

- Router administration, credentials, user creation, and Git/SSH private keys.
- Automatic coordinator initialization from a trustworthy clock after cold boot.
- Codec Zero mixer setup and recording validation until hardware is available.
- Collector service, data transfer, and acoustic sample synchronization.
- Exact package version pinning and broader configuration management.

If Chrony configuration needs rollback, restore the saved original and restart:

```sh
sudo cp -a /etc/chrony/chrony.conf.pre-acoustics /etc/chrony/chrony.conf
sudo systemctl restart chrony
```

This does not undo package installations or network settings.
