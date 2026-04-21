#!/usr/bin/env bash
set -euo pipefail

if [[ "$(id -u)" -ne 0 ]]; then
  echo "Execute ce script en root (sudo)."
  exit 1
fi

echo "[1/5] Paquets de base..."
apt update
apt install -y ca-certificates curl gnupg lsb-release openssh-server ufw

echo "[2/5] Installation Docker..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | tee /etc/apt/sources.list.d/docker.list > /dev/null
apt update
apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "[3/5] Firewall minimum..."
ufw allow OpenSSH
ufw allow 1194/udp
ufw --force enable

echo "[4/5] Activer docker..."
systemctl enable docker
systemctl start docker

echo "[5/5] Fini."
echo "Ajoute ton utilisateur au groupe docker puis reconnecte-toi:"
echo "sudo usermod -aG docker <ton_user>"
