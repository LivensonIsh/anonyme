#!/data/data/com.termux/files/usr/bin/bash

echo -e "\e[1;32m[+] Initialisation du mode Termux pour Anonyme...\e[0m"

pkg update -y && pkg upgrade -y
pkg install git curl tor hydra ruby python gem proot-distro -y
gem install whatweb

echo -e "\e[1;34m[+] Clonage du projet...\e[0m"
git clone https://github.com/LivensonIsh/anonyme.git
cd anonyme

echo -e "\e[1;34m[+] Application du profil Termux...\e[0m"
cp config/termux_mode.yaml config/current.yaml

echo -e "\e[1;34m[+] Lancement du setup...\e[0m"
bash install.sh --mode termux
