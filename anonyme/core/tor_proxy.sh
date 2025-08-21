#!/bin/bash
echo "[+] Lancement Tor + Proxychains..."
tor &>/dev/null &
sleep 5
proxychains -q curl https://check.torproject.org | grep -q "Congratulations" && echo "[✓] Tor actif" || echo "[✗] Tor non fonctionnel"