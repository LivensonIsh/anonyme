#!/bin/bash
iface=$(ip route | grep default | awk '{print $5}')
echo "[+] Spoofing MAC sur $iface..."
ip link set $iface down
macchanger -r $iface
ip link set $iface up