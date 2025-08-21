#!/data/data/com.termux/files/usr/bin/bash

echo "[*] Vérification de l’environnement Termux..."

if [[ "$PREFIX" == "/data/data/com.termux/files/usr" ]]; then
    echo "[+] Environnement Termux détecté"
    export ANONYME_MODE=termux
else
    echo "[!] Environnement non reconnu comme Termux"
    export ANONYME_MODE=default
fi