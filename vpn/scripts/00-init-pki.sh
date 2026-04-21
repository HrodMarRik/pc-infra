#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT_DIR"

if [[ ! -f ".env" ]]; then
  echo "Fichier .env introuvable dans $ROOT_DIR"
  exit 1
fi

# shellcheck disable=SC1091
source ".env"

if [[ -z "${OPENVPN_SERVER_URL:-}" || -z "${OPENVPN_SERVER_SUBNET:-}" || -z "${HOME_LAN_CIDR:-}" ]]; then
  echo "Variables OPENVPN_SERVER_URL / OPENVPN_SERVER_SUBNET / HOME_LAN_CIDR manquantes dans .env"
  exit 1
fi

mkdir -p vpn/openvpn-data

if [[ -f "vpn/openvpn-data/pki/ca.crt" ]]; then
  echo "PKI deja initialisee. Rien a faire."
  exit 0
fi

echo "Initialisation OpenVPN..."
docker run --rm -v "$ROOT_DIR/vpn/openvpn-data:/etc/openvpn" kylemanna/openvpn:2.6 ovpn_genconfig \
  -u "udp://${OPENVPN_SERVER_URL}:${OPENVPN_UDP_PORT:-1194}" \
  -s "${OPENVPN_SERVER_SUBNET}" \
  -p "route ${HOME_LAN_CIDR}"

docker run --rm -it -v "$ROOT_DIR/vpn/openvpn-data:/etc/openvpn" kylemanna/openvpn:2.6 ovpn_initpki

echo "PKI creee. Lance 'docker compose up -d openvpn' pour demarrer le serveur VPN."
