# Linux Firewall Administration with iptables

## Présentation

Ce laboratoire pratique porte sur la mise en place et l'administration d'un pare-feu Linux avec **iptables**.

L'objectif est de comprendre le fonctionnement du filtrage réseau sous Linux, de contrôler les connexions entrantes et sortantes et de renforcer la sécurité d'un serveur.

## Objectifs

- Comprendre le fonctionnement du pare-feu Linux.
- Maîtriser les chaînes INPUT, OUTPUT et FORWARD.
- Configurer des règles de filtrage réseau.
- Autoriser ou bloquer des ports et protocoles.
- Utiliser conntrack pour gérer les connexions établies.
- Appliquer une politique de sécurité restrictive.
- Sauvegarder et restaurer les règles du pare-feu.
- Rendre les configurations persistantes après redémarrage.

## Environnement technique

| Composant | Technologie |
|---|---|
| Système serveur | Rocky Linux |
| Machine cliente | Kali Linux |
| Pare-feu | iptables |
| Virtualisation | VirtualBox |

## Travaux pratiques

1. Vérification et préparation de l'environnement.
2. Initialisation des règles du pare-feu.
3. Autorisation du trafic local (loopback).
4. Gestion des connexions avec conntrack.
5. Configuration des règles INPUT, OUTPUT et FORWARD.
6. Autorisation et blocage de services réseau.
7. Mise en place d'une politique par défaut.
8. Sauvegarde et restauration des règles.
9. Tests de filtrage depuis une machine cliente.

## Organisation du projet

- `configurations/` : fichiers de configuration du pare-feu.
- `scripts/` : scripts d'automatisation.
- `documentation/` : explications et procédures techniques.

## Résultat attendu

Disposer d'un pare-feu Linux fonctionnel permettant de contrôler les communications réseau et de renforcer la sécurité du serveur.

---

**Type :** Laboratoire pratique personnel  
**Domaine :** Administration Linux / Sécurité réseau
