# Plan projet PC / reseau (separe du TP3 Docker)

Ce plan concerne ton projet infra personnel:

- serveur maison Ubuntu
- PC tour Windows
- 4 laptops (1 Windows, 3 Ubuntu)
- 2 VPS
- acces distant VPN + SSH

Ce plan est volontairement separe de la stack TP3 Docker.

## Objectif du projet PC

- Acceder a ton reseau maison a distance via VPN.
- SSH vers tes machines maison et tes VPS.
- Construire une base infra pour automatisation (mails, agenda, agregation) et domotique.

## Phases du projet PC

## Phase 1 - Socle serveur maison

- Script cible: `ops/server-ubuntu/setup-server.sh`
- Installer Docker, SSH, firewall.
- Ouvrir strictement UDP `1194` pour OpenVPN.

## Phase 2 - VPN et identites appareils

- Scripts cibles:
  - `vpn/scripts/00-init-pki.sh`
  - `vpn/scripts/10-create-client.sh`
  - `vpn/scripts/20-revoke-client.sh`
- Regle: 1 profil `.ovpn` par appareil, non partage.

## Phase 3 - Configuration clients

- Windows: `ops/clients/windows/setup-client.ps1`
- Ubuntu: `ops/clients/ubuntu/setup-client.sh`
- Mapping: `ops/devices-map.md`

## Phase 4 - VPS (hors passerelle VPN)

- Script cible: `ops/vps/setup-vps.sh`
- Durcissement SSH: `ops/vps/sshd-hardening.conf`
- Les VPS restent des cibles SSH/applicatives, pas une passerelle vers ton LAN.

## Phase 5 - Exploitation quotidienne

- Utiliser les alias SSH (`ssh_config`) pour:
  - `home-server`
  - `home-tower-win`
  - `vps-site`
  - `vps-tools`
- Revoquer immediatement un certificat en cas de perte d'appareil.

## Notes de separation

- Le TP3 Docker reste dans `../tp3-homelab`.
- Le projet PC est ce document + le dossier `ops/` + le dossier `vpn/`.
