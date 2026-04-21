#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "[1/4] Creation des dossiers persistants..."
mkdir -p vpn/openvpn-data homeassistant/config

echo "[2/4] Verification du .env..."
if [[ ! -f ".env" ]]; then
  echo "Fichier .env absent. Copie .env et complete les valeurs."
  exit 1
fi

echo "[3/4] Demarrage stack pc-infra..."
docker compose pull
docker compose up -d

echo "[4/4] Etat des services..."
docker compose ps

cat <<'EOF'

Stack pc-infra demarree.
- OpenVPN endpoint: UDP 1194
- Home Assistant:   http://localhost:8123

Etapes suivantes:
1) ./vpn/scripts/00-init-pki.sh
2) ./vpn/scripts/10-create-client.sh <client-name>
EOF
