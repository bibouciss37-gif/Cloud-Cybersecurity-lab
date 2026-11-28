
#!/bin/bash

# ==========================================
# Linux Firewall - iptables
# Configuration du pare-feu
# ==========================================

# Vérification des privilèges administrateur
if [[ $EUID -ne 0 ]]; then
    echo "Erreur : exécutez ce script avec sudo."
    exit 1
fi

# Vider les anciennes règles
iptables -F
iptables -X

# Définir les politiques par défaut
iptables -P INPUT DROP
iptables -P FORWARD DROP
iptables -P OUTPUT ACCEPT

# Autoriser le trafic local
iptables -A INPUT -i lo -j ACCEPT

# Autoriser les connexions établies et associées
iptables -A INPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
iptables -A OUTPUT -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT

# Autoriser SSH depuis Kali Linux
iptables -A INPUT -p tcp -s 192.168.10.61 --dport 22 -m conntrack --ctstate NEW -j ACCEPT

# Autoriser HTTP
iptables -A INPUT -p tcp --dport 80 -m conntrack --ctstate NEW -j ACCEPT

echo "Configuration du pare-feu appliquée avec succès."
