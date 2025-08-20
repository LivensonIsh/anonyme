# Installation de Anonyme

## 📦 Dépendances requises

Assurez-vous que les outils suivants sont installés :

- `macchanger`
- `proxychains-ng`
- `tor`
- `dnscrypt-proxy`
- `curl`, `dig`, `nslookup`, `host`
- `hydra`, `whatweb`
- `lxc` ou `systemd-nspawn` (pour les containers)
- `firejail`, `firefox` (pour sandbox navigateur)

## 🛠️ Installation

```bash
git clone https://github.com/ros-cpy/anonyme.git
cd anonyme
bash install.sh          # mode interactif
bash install.sh --silent # mode silencieux (log uniquement)
chmod +x launcher.sh