cat > opnsense-firewall/configurations/network-topology.md <<'EOF'
# Topologie réseau - OPNsense

## 1. Présentation

Ce projet utilise OPNsense comme pare-feu afin de contrôler les communications entre trois zones réseau :

- LAN : réseau interne des utilisateurs.
- WAN : réseau externe représentant Internet.
- DMZ : zone démilitarisée hébergeant un serveur Web.

## 2. Architecture réseau

| Interface | Zone | Rôle |
|---|---|---|
| E1 | LAN | Réseau interne des utilisateurs |
| E2 | WAN | Accès vers Internet |
| E3 | DMZ | Hébergement du serveur Web |

## 3. Schéma logique

```text
                 INTERNET
                    |
                   WAN
                    |
                 [OPNsense]
                  /      \
                 /        \
               LAN        DMZ
                |           |
          PC utilisateur  Serveur Web
