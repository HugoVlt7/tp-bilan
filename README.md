# TP Bilan intermédiaire – WordPress & Zabbix sous Docker

Hugo Volant – BTS SIO SISR 2ème année – Lycée Saint-Luc, Cambrai

## Objectif
Déployer WordPress et Zabbix avec Docker sur une VM Debian 12 minimale,
avec installation de Docker par un script bash.

## Contenu du dépôt
| Fichier | Rôle |
|---|---|
| `install_docker.sh` | Installe Docker et Docker Compose (dernière version, dépôt officiel Docker), procédure recommandée pas de lien vers un script |
| `docker-compose.yml` | Déploie WordPress (+ MariaDB) et Zabbix 7.0 LTS (+ PostgreSQL) |

## Prérequis
- Debian 12 avec un accès Internet
- 2 vCPU, 4 Go RAM, 20 Go d'espace sur le disque
- Être root ou utiliser `sudo`


## Installation
Commandes à lancer en **root**, avec un utilisateur normal, ajouter 'sudo' devant 'apt'
```bash
apt update && apt install -y git
git clone https://github.com/HugoVlt7/tp-bilan.git
cd tp-bilan
chmod +x install_docker.sh
./install_docker.sh
docker compose up -d
```
Le premier lancement télécharge les images, il dure donc quelques minutes 

## Accès
Remplacer `IP_VM` par l'IP de la VM

| Service | URL | Identifiants par défaut |
|---|---|---|
| WordPress | http://IP_VM:8080 | créés lors de l'assistant d'installation |
| Zabbix | http://IP_VM:8081 | Admin / zabbix (à changer à la 1re connexion) |

## Mapping des ports
| Port VM | Conteneur | Port conteneur |
|---|---|---|
| 8080 | wordpress | 80 |
| 8081 | zabbix-web | 8080 |

Les bases de données ne sont pas exposées sur la VM.

## Exploitation
| Action | Commande |
|---|---|
| État des conteneurs | `docker compose ps` |
| Logs d'un service | `docker compose logs zabbix-server` |
| Arrêter | `docker compose stop` |
| Redémarrer | `docker compose start` |
| Supprimer les conteneurs (données conservées) | `docker compose down` |
| Tout supprimer (données comprises) | `docker compose down -v` |
| Mettre à jour les images | `docker compose pull && docker compose up -d` |

## Remarques
- L'alerte « Zabbix agent is not available » est normale car il n'y a aucun agent de déployé sur le compose.
- Les mots de passe des bases sont dans le `docker-compose.yml` (environnement de TP).
  En prod, ils seraient placés dans un fichier `.env` exclu du dépôt.
