echo "=== SYSTEM ==="
hostnamectl
cat /etc/os-release
free -h
df -h /

echo "=== NETWORK ==="
ip -br -4 addr
ip route
nmcli -f NAME,TYPE,DEVICE,AUTOCONNECT con show

echo "=== TIME ==="
timedatectl
systemctl is-active systemd-timesyncd
systemctl is-active chrony

echo "=== AUDIO ==="
aplay -l
arecord -l
cat /proc/asound/cards

echo "=== SOFTWARE ==="
python3 --version
git --version
sox --version
emacs --version | head -n 1

echo "=== PACKAGES ==="
apt-mark showmanual
