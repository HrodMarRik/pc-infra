#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <client-name>"
  exit 1
fi

CLIENT_NAME="$1"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT_DIR"

mkdir -p vpn/clients

if [[ ! -f "vpn/openvpn-data/pki/ca.crt" ]]; then
  echo "PKI non initialisee. Lance d'abord ./vpn/scripts/00-init-pki.sh"
  exit 1
fi

echo "Creation du certificat client: $CLIENT_NAME"
docker run --rm -v "$ROOT_DIR/vpn/openvpn-data:/etc/openvpn" kylemanna/openvpn:2.6 \
  easyrsa build-client-full "$CLIENT_NAME" nopass

echo "Export du profil .ovpn..."
docker run --rm -v "$ROOT_DIR/vpn/openvpn-data:/etc/openvpn" kylemanna/openvpn:2.6 \
  ovpn_getclient "$CLIENT_NAME" > "vpn/clients/${CLIENT_NAME}.ovpn"

echo "Profil genere: vpn/clients/${CLIENT_NAME}.ovpn"
echo "Copie ce fichier sur l'appareil cible puis importe-le dans OpenVPN Connect."
