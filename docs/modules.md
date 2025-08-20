---

## 📘 `docs/modules.md` – Détails des Modules

```markdown
# Modules Pentest – Anonyme

## 🔍 scan_web.sh

- Reconnaissance web avec rotation d'User-Agent
- Utilise `whatweb` pour fingerprinting
- Entrée : domaine ou IP cible

## 🔐 brute_login.sh

- Bruteforce HTTP login via `hydra`
- Entrée : URL cible
- Wordlist configurable dans `presets/`

## 🎭 phish_sim.sh

- Lance un container jetable avec serveur Apache
- Injecte une page de phishing simulée
- Utile pour tests de pivot ou sensibilisation

## 🌐 recon_dns.sh

- Résolution DNS avancée
- Utilise `dig`, `nslookup`, `host`
- Entrée : domaine cible

## 🧪 À venir

- `enum_ssl.sh` : scan de certificats SSL
- `spoof_email.sh` : simulation d’envoi SMTP
- `scan_ports.sh` : wrapper Nmap avec cloaking