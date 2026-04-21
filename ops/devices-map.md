# Mapping des fichiers a executer par machine (projet PC separe)

## Serveur maison (Ubuntu Server)
- Script: `ops/server-ubuntu/setup-server.sh`
- Stack Docker: `bootstrap-infra.sh` puis `docker compose up -d`
- VPN PKI: `vpn/scripts/00-init-pki.sh`

## PC tour Windows
- Script: `ops/clients/windows/setup-client.ps1`
- Profil VPN attendu: `vpn/clients/tour-windows.ovpn`

## PC portable Windows
- Script: `ops/clients/windows/setup-client.ps1`
- Profil VPN attendu: `vpn/clients/laptop-win.ovpn`

## PC portable Ubuntu #1
- Script: `ops/clients/ubuntu/setup-client.sh`
- Profil VPN attendu: `vpn/clients/laptop-ubuntu-1.ovpn`

## PC portable Ubuntu #2
- Script: `ops/clients/ubuntu/setup-client.sh`
- Profil VPN attendu: `vpn/clients/laptop-ubuntu-2.ovpn`

## PC portable Ubuntu #3
- Script: `ops/clients/ubuntu/setup-client.sh`
- Profil VPN attendu: `vpn/clients/laptop-ubuntu-3.ovpn`

## VPS #1
- Script: `ops/vps/setup-vps.sh`
- SSH policy: `ops/vps/sshd-hardening.conf`

## VPS #2
- Script: `ops/vps/setup-vps.sh`
- SSH policy: `ops/vps/sshd-hardening.conf`
