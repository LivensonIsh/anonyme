#!/bin/bash

LOGFILE="$HOME/anonyme/logs/uninstall.log"
DRY_RUN=false

# Détection de l’environnement
if command -v termux-info >/dev/null 2>&1; then
    ENV="termux"
else
    ENV="linux"
fi

# Fonction de log
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" | tee -a "$LOGFILE"
}

# Confirmation
confirm() {
    read -p "Confirmer la désinstallation de Anonyme ? [y/N] " choice
    case "$choice" in
        y|Y ) return 0 ;;
        * ) echo "Annulé."; exit 1 ;;
    esac
}

# Analyse des arguments
if [[ "$1" == "--dry-run" ]]; then
    DRY_RUN=true
    echo "[*] Mode simulation activé (aucune suppression réelle)."
fi

confirm
log "Démarrage de la désinstallation (env: $ENV, dry-run: $DRY_RUN)"

# Suppression du dossier principal
if [ "$DRY_RUN" = false ]; then
    rm -rf "$HOME/anonyme"
    log "Dossier ~/anonyme supprimé."
else
    log "[dry-run] Suppression simulée : ~/anonyme"
fi

# Suppression des dépendances
if [ "$DRY_RUN" = false ]; then
    if [ "$ENV" = "linux" ]; then
        sudo apt remove -y hydra tor proxychains dnscrypt-proxy curl whatweb
        log "Dépendances Linux supprimées."
    else
        pkg uninstall -y hydra tor proxychains curl ruby python proot-distro
        gem uninstall whatweb
        log "Dépendances Termux supprimées."
    fi
else
    log "[dry-run] Suppression simulée des dépendances ($ENV)"
fi

log "Désinstallation terminée."
