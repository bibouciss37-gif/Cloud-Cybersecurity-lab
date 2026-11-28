
## 2. Créer `firewall-rules.md`

Copie-colle :

```bash
cat > opnsense-firewall/documentation/firewall-rules.md <<'EOF'
# Politique de filtrage - OPNsense

## 1. Objectif

Définir les règles de filtrage permettant de contrôler les communications entre le LAN, le WAN et la DMZ.

## 2. Règles de filtrage

| Source | Destination | Protocole / Service | Action |
|---|---|---|---|
| LAN | DMZ | HTTP (80) | Autoriser |
| LAN | DMZ | HTTPS (443) | Autoriser |
| WAN | DMZ | HTTP (80) | Bloquer |
| WAN | DMZ | HTTPS (443) | Bloquer |
| DMZ | WAN | HTTP (80) | Bloquer |
| DMZ | WAN | HTTPS (443) | Bloquer |
| LAN | WAN | YouTube | Bloquer |

## 3. Explication des règles

### Autoriser HTTP et HTTPS entre LAN et DMZ

Les utilisateurs du réseau interne doivent pouvoir accéder au serveur Web hébergé dans la DMZ.

- HTTP : port TCP 80.
- HTTPS : port TCP 443.

### Bloquer HTTP et HTTPS entre WAN et DMZ

Les connexions HTTP et HTTPS provenant du réseau externe vers la DMZ doivent être bloquées.

Les connexions HTTP et HTTPS initiées depuis la DMZ vers le WAN doivent également être bloquées.

### Bloquer YouTube entre LAN et WAN

Les utilisateurs du réseau interne ne doivent pas pouvoir accéder à YouTube.

Cette restriction nécessite une méthode de filtrage adaptée, par exemple une politique DNS ou un proxy. Un simple blocage d'une adresse IP peut être insuffisant, car les adresses des services peuvent changer.

## 4. Principe de fonctionnement

OPNsense analyse les paquets réseau et applique les règles de filtrage associées à chaque interface.

Les règles doivent être placées dans le bon ordre afin d'éviter qu'une autorisation générale ne contourne une restriction.

## 5. Vérifications

Après configuration, effectuer les tests suivants :

- Vérifier que le PC du LAN accède au serveur Web de la DMZ en HTTP.
- Vérifier que le PC du LAN accède au serveur Web de la DMZ en HTTPS.
- Vérifier que les connexions HTTP et HTTPS WAN-DMZ sont bloquées dans les deux sens.
- Vérifier que l'accès à YouTube depuis le LAN est bloqué.
- Consulter les journaux du pare-feu pour contrôler les connexions autorisées et bloquées.
EOF
