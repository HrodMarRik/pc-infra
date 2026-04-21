#!/usr/bin/env bash
set -euo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Execute ce script en root (sudo)."
  exit 1
fi

echo "[1/4] Mises a jour..."
apt update && apt upgrade -y

echo "[2/4] Outils..."
apt install -y ufw fail2ban openssh-server curl

echo "[3/4] Durcissement SSH..."
install -d /etc/ssh/sshd_config.d
cp "$(dirname "${BASH_SOURCE[0]}")/sshd-hardening.conf" /etc/ssh/sshd_config.d/10-homelab-hardening.conf
systemctl restart ssh

echo "[4/4] Firewall..."
ufw allow OpenSSH
ufw --force enable

echo "VPS pret. Pense a desactiver l'auth mot de passe seulement apres validation de tes cles SSH."
