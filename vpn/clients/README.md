# Profils OpenVPN par appareil

Genere un profil par appareil (1 certificat unique par machine):

```bash
./vpn/scripts/10-create-client.sh laptop-win
./vpn/scripts/10-create-client.sh laptop-ubuntu-1
./vpn/scripts/10-create-client.sh laptop-ubuntu-2
./vpn/scripts/10-create-client.sh laptop-ubuntu-3
./vpn/scripts/10-create-client.sh tour-windows
```

Les fichiers `.ovpn` apparaitront dans ce dossier.

## Convention conseillee

- `laptop-win.ovpn`
- `laptop-ubuntu-1.ovpn`
- `laptop-ubuntu-2.ovpn`
- `laptop-ubuntu-3.ovpn`
- `tour-windows.ovpn`

Ne partage jamais un meme profil entre deux appareils.
