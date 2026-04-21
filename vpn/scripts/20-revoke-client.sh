#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <client-name>"
  exit 1
fi

CLIENT_NAME="$1"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT_DIR"

if [[ ! -f "vpn/openvpn-data/pki/ca.crt" ]]; then
  echo "PKI non initialisee."
  exit 1
fi

echo "Revocation du client: $CLIENT_NAME"
docker run --rm -it -v "$ROOT_DIR/vpn/openvpn-data:/etc/openvpn" kylemanna/openvpn:2.6 \
  easyrsa revoke "$CLIENT_NAME"

docker run --rm -v "$ROOT_DIR/vpn/openvpn-data:/etc/openvpn" kylemanna/openvpn:2.6 \
  easyrsa gen-crl

echo "CRL regeneree. Redemarre le service OpenVPN:"
echo "docker compose restart openvpn"
