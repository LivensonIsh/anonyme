#!/usr/bin/env bash

# ┌────────────────────────────────────────────┐
# │     Anonyme - Script d'installation        │
# └────────────────────────────────────────────┘

set -e

SILENT=false
LOGFILE="logs/install.log"
DEPENDENCIES=(macchanger proxychains tor dnscrypt-proxy curl dig hydra whatweb)
DIRS=(presets/vpn_profiles logs modules core utils layout)
CONFIGS=(
  ["presets/default/proxychains.conf"]="presets/proxychains.conf"
  ["presets/default/dnscrypt.toml"]="presets/dnscrypt.toml"
)

function log() {
  echo "$1" | tee -a "$LOGFILE"
}

function silent_log() {
  $SILENT && echo "$1" >> "$LOGFILE" || log "$1"
}

function parse_args() {
  [[ "$1" == "--silent" ]] && SILENT=true
}

function check_dependencies() {
  silent_log "[+] Vérification des dépendances..."
  for cmd in "${DEPENDENCIES[@]}"; do
    if ! command -v "$cmd" &>/dev/null; then
      silent_log "[!] $cmd est manquant. Veuillez l’installer."
    else
      silent_log "[✓] $cmd trouvé."
    fi
  done
}

function create_directories() {
  silent_log "[+] Création des dossiers requis..."
  for dir in "${DIRS[@]}"; do
    mkdir -p "$dir"
    silent_log "[✓] $dir prêt."
  done
}

function copy_configs() {
  silent_log "[+] Copie des fichiers de configuration..."
  for src in "${!CONFIGS[@]}"; do
    dst="${CONFIGS[$src]}"
    if [[ -f "$src" ]]; then
      cp "$src" "$dst"
      silent_log "[✓] $dst copié depuis $src."
    else
      silent_log "[!] Fichier source manquant : $src"
    fi
  done
}

function set_permissions() {
  silent_log "[+] Attribution des droits d’exécution..."
  find . -type f -name "*.sh" -exec chmod +x {} \;
  silent_log "[✓] Droits attribués aux scripts."
}

function finalize() {
  silent_log "[✓] Installation terminée."
  $SILENT || echo -e "\nLancez ./launcher.sh pour démarrer Anonyme."
}

# ── Exécution ────────────────────────────────
parse_args "$1"
mkdir -p "$(dirname "$LOGFILE")"
echo "[*] Démarrage de l’installation..." > "$LOGFILE"

check_dependencies
create_directories
copy_configs
set_permissions
finalize