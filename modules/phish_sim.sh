#!/bin/bash
echo "[+] Simulation phishing dans container jetable..."
lxc launch images:debian/phishing phishing-sim
lxc exec phishing-sim -- bash -c "apt update && apt install -y apache2"
lxc file push /path/to/fake_login.html phishing-sim/var/www/html/index.html
lxc exec phishing-sim -- systemctl start apache2
echo "[✓] Serveur phishing actif dans container"