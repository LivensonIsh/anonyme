#!/bin/bash
mkdir -p presets/userlists/tmp

# Téléchargement
curl -s -o presets/userlists/tmp/seclists.txt https://raw.githubusercontent.com/danielmiessler/SecLists/master/Usernames/top-usernames-shortlist.txt
curl -s -o presets/userlists/tmp/jeanphorn.txt https://raw.githubusercontent.com/jeanphorn/wordlist/master/usernames.txt

# Fusion + dédoublonnage
cat presets/userlists/tmp/*.txt | sort -u > presets/userlists/common_users.txt

# Nettoyage
rm -r presets/userlists/tmp
echo "[+] Liste fusionnée enregistrée dans common_users.txt"
