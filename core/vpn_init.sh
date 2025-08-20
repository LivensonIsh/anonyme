#!/bin/bash

# ┌────────────────────────────────────────────┐
# │        VPN Initialisation – Anonyme        │
# └────────────────────────────────────────────┘

CONFIG_FILE="config/current.yaml"
VPN_PROVIDER=$(grep "vpn_provider:" "$CONFIG_FILE" | awk '{print $2}')
LOGFILE="logs/vpn.log"

log() {
  echo "[VPN] $1" | tee -a "$LOGFILE"
}

check_ip() {
  ip=$(curl -s https://api.myip.com | jq -r '.ip')
  log "IP publique actuelle : $ip"
}

connect_mullvad() {
  log "Connexion via Mullvad CLI..."
  mullvad connect
  sleep 2
  mullvad status | tee -a "$LOGFILE"
  check_ip
}

connect_protonvpn() {
  log "Connexion via ProtonVPN CLI..."
  protonvpn-cli c -f
  sleep 2
  protonvpn-cli status | tee -a "$LOGFILE"
  check_ip
}

connect_wireguard() {
  log "Connexion via WireGuard..."
  wg-quick up presets/vpn_profiles/wg0.conf
  sleep 2
  wg show | tee -a "$LOGFILE"
  check_ip
}

fallback_orbot() {
  log "Mode Termux détecté : utilisation d'Orbot via proxychains"
  log "Assurez-vous qu'Orbot est actif sur 127.0.0.1:9050"
  proxychains curl https://api.myip.com | tee -a "$LOGFILE"
}

# ── Lancement ────────────────────────────────

log "Initialisation VPN avec provider : $VPN_PROVIDER"

case "$VPN_PROVIDER" in
  mullvad) connect_mullvad ;;
  protonvpn) connect_protonvpn ;;
  wireguard) connect_wireguard ;;
  orbot) fallback_orbot ;;
  *) log "Provider inconnu ou non configuré : $VPN_PROVIDER" ;;
esac