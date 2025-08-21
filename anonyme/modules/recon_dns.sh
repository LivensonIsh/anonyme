#!/bin/bash
target=$1
echo "[+] Résolution DNS avancée pour $target..."
dig $target ANY +short
nslookup $target
host $target