
🕶️ Anonyme – Outil CLI pour Pentest en Mode Invisible

Anonyme est un framework modulaire conçu pour les professionnels du pentest souhaitant opérer en environnement cloisonné, rootless, et anonymisé. Il combine spoofing réseau, hygiène système, branding CLI, et modules d’attaque scriptables.

---

⚙️ Installation

📦 Dépendances

Assurez-vous que les outils suivants sont installés :

- macchanger, proxychains-ng, tor, dnscrypt-proxy
- curl, dig, nslookup, host
- hydra, whatweb
- lxc ou systemd-nspawn (pour containers jetables)
- firejail, firefox (pour sandbox navigateur)

🛠️ Clonage

`bash
git clone https://github.com/LivensonIsh/anonyme.git
cd anonyme
chmod +x launcher.sh
`

⚙️ installations dans termux 

`bash
pkg update && pkg upgrade -y
pkg install git curl tor hydra ruby python proot-distro -y
gem install whatweb
`

🚀Bootstrap automatique

`bash 
curl -s https://raw.githubusercontent.com/LivensonIsh/anonyme/main/termux_bootstrap.sh | bash
`

---

🧩 Structure du Projet

`
anonyme/
├── launcher.sh              # Interface CLI principale
├── config.yaml              # Configuration centralisée
├── core/                    # Fonctions anonymat système
├── layout/                  # Branding et interface CLI
├── modules/                 # Modules pentest
├── presets/                 # Configs VPN, DNS, UA
├── utils/                   # Nettoyage, vérification, sandbox
└── docs/                    # Documentation technique
`

---

🚀 Lancement

🔧 Mode interactif

`bash
./launcher.sh
`

Affiche le menu CLI avec branding ASCII, options anonymat, et modules d’attaque.

🧬 Lancement modulaire

Tu peux exécuter chaque composant indépendamment :

`bash
bash core/mac_spoof.sh
bash core/vpn_init.sh
bash modules/scan_web.sh target.com
bash utils/purge_logs.sh
`

---

🧼 Nettoyage

Pour purger les logs, historiques shell, et traces système :

`bash
bash utils/purge_logs.sh
`

- Supprime ~/.bashhistory, ~/.zshhistory
- Vide les journaux via journalctl
- Désactive l’historique shell en session

---

🔍 Vérification d’anonymat

Pour tester ton IP publique et détecter les fuites DNS :

`bash
bash utils/leak_test.sh
`

- Affiche l’IP via curl
- Résout via OpenDNS pour détecter les fuites


### 🔧 Désinstallation

Pour supprimer proprement Anonyme :

```bash
bash scripts/uninstall.sh

---
option élégantes pour intégrer la commande uninstall et recommandée

dans la racine  tu rends le CLI exécutable :

`bash
chmod +x bin/anonyme
`

Et tu ajoutes à ton PATH :

`bash
export PATH="$HOME/anonyme/bin:$PATH"
`

Tu peux alors exécuter :

`bash
anonyme uninstall
`

---

🔹 Option 2 : Appel direct depuis la racine

Si tu préfères ne pas créer de CLI pour l’instant, tu peux simplement documenter :

`bash
bash scripts/uninstall.sh
`

## 🧩 Bonus CLI : intégration dans `anonyme.sh`


```bash
./anonyme uninstall

---

🧠 Modules inclus

| Module            | Fonction                          |
|------------------|-----------------------------------|
| scan_web.sh     | Fingerprinting web avec UA rotatif |
| brute_login.sh  | Bruteforce HTTP login             |
| phish_sim.sh    | Container phishing simulé         |
| recon_dns.sh    | Résolution DNS avancée            |

---

🧱 Configuration

Le fichier config.yaml permet de définir :

`yaml
stealth_mode: true
vpn_provider: mullvad
dns_strategy: dnscrypt
ui_theme: cyberpunk
`

---

🧬 Philosophie

Anonyme est conçu pour :

- Ne laisser aucune trace
- Être entièrement scriptable
- S’adapter aux environnements rootless
- Offrir une interface CLI professionnelle et personnalisable

