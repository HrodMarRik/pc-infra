# Projet PC infra (separe du TP3)

Ce dossier contient le projet machines/VPN/VPS.
Le TP3 Docker reste dans `../tp3-homelab`.

## Premier clone

```bash
cp .env.example .env
nano .env
```

## Lancement rapide

```bash
cd pc-infra
chmod +x bootstrap-infra.sh ops/server-ubuntu/setup-server.sh vpn/scripts/*.sh
./bootstrap-infra.sh
```

## Plan et mapping

- `PC_PROJECT_PLAN.md`
- `ops/devices-map.md`

## Variables a completer

Dans `.env`:

- `OPENVPN_SERVER_URL`
- `OPENVPN_SERVER_SUBNET`
- `HOME_LAN_CIDR`
