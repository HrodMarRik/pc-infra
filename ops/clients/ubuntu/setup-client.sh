#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SSH_DIR="$HOME/.ssh"
VPN_DIR="$HOME/openvpn"

echo "[1/4] Dependances..."
sudo apt update
sudo apt install -y openvpn openssh-client

echo "[2/4] Dossiers..."
mkdir -p "$SSH_DIR" "$VPN_DIR"
chmod 700 "$SSH_DIR"

echo "[3/4] SSH config..."
cp "$SCRIPT_DIR/ssh_config" "$SSH_DIR/config"
chmod 600 "$SSH_DIR/config"

echo "[4/4] Instructions VPN..."
echo "Copie ton profil .ovpn dans: $VPN_DIR"
echo "Connexion test:"
echo "sudo openvpn --config $VPN_DIR/<ton-profil>.ovpn"
echo "Puis: ssh home-server"
