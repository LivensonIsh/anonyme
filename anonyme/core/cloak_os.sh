#!/bin/bash
echo "[+] Masquage fingerprint OS..."
echo "Disabling banners and kernel info..."
echo "" > /etc/issue
echo "" > /etc/issue.net
echo "" > /etc/motd
sysctl -w kernel.randomize_va_space=2