#!/bin/bash
echo "[+] Vérification environnement..."
command -v macchanger >/dev/null || echo "[!] macchanger manquant"
command -v proxychains >/dev/null || echo "[!] proxychains manquant"
command -v tor >/dev/null || echo "[!] tor manquant"