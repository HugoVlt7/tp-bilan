#!/bin/bash
# install_docker.sh - Installe Docker et Docker Compose (dernière version) sur Debian
set -e  # arrêt à la première erreur

# Prérequis
apt-get update
apt-get install -y ca-certificates curl

# Clé GPG officielle de Docker (vérifie l'authenticité des paquets)
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc

# Ajout du dépôt officiel Docker
echo "deb [signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/debian $(. /etc/os-release && echo $VERSION_CODENAME) stable" > /etc/apt/sources.list.d/docker.list

# Installation de Docker et du plugin Compose
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Vérification
docker --version
docker compose version
