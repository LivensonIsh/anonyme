#!/bin/bash
echo "[+] Test de fuite IP/DNS..."
curl -s https://api.myip.com
dig +short myip.opendns.com @resolver1.opendns.com