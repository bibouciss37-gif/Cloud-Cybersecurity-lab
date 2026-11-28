# Network Firewall Implementation with OPNsense

## Présentation

Ce laboratoire pratique consiste à déployer et configurer un pare-feu réseau avec **OPNsense** dans un environnement virtualisé.

Le projet vise à mettre en place une infrastructure réseau segmentée afin de contrôler les communications entre différents réseaux et de protéger les ressources internes.

## Objectifs

- Installer et configurer OPNsense.
- Comprendre le fonctionnement d'un pare-feu réseau.
- Configurer les interfaces WAN, LAN et DMZ.
- Mettre en place une segmentation réseau.
- Configurer des règles de filtrage.
- Autoriser et bloquer des flux réseau selon les besoins.
- Contrôler les communications entre les différentes zones.
- Analyser les journaux du pare-feu.
- Tester et valider les règles de sécurité.

## Architecture réseau

L'infrastructure sera organisée autour de trois zones :

| Interface | Zone | Rôle |
|---|---|---|
| WAN | Réseau externe | Accès vers le réseau extérieur |
| LAN | Réseau interne | Connexion des machines clientes |
| DMZ | Zone démilitarisée | Hébergement d'un serveur Web |

## Environnement technique

| Composant | Technologie |
|---|---|
| Pare-feu | OPNsense |
| Virtualisation | VirtualBox |
| Serveur Web | Ubuntu Server |
| Client de test | Kali Linux |

## Travaux pratiques

1. Installation d'OPNsense dans VirtualBox.
2. Configuration des interfaces WAN, LAN et DMZ.
3. Attribution des adresses IP.
4. Configuration des règles de filtrage.
5. Autorisation des communications nécessaires.
6. Blocage des flux non autorisés.
7. Mise en place d'un serveur Web dans la DMZ.
8. Tests de connectivité et de filtrage.
9. Analyse des journaux et vérification des événements.

## Organisation du projet

- `configurations/` : paramètres et configurations réseau.
- `documentation/` : procédures d'installation et de configuration.

## Résultat attendu

Déployer une infrastructure réseau segmentée et sécurisée grâce à OPNsense, avec un contrôle des communications entre le réseau interne, le réseau externe et la DMZ.

---

**Type :** Laboratoire pratique personnel  
**Domaine :** Réseaux informatiques / Cybersécurité
