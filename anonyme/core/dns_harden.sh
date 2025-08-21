#!/bin/bash
echo "[+] Configuration DNS anonymes..."
systemctl stop systemd-resolved
echo "nameserver 127.0.0.1" > /etc/resolv.conf
dnscrypt-proxy -config /path/to/presets/dnscrypt.toml &