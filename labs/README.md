# m106 — Environnement de TP

MariaDB 11.4 et Adminer (interface web). La base de référence `veloloc` est préchargée :
huit tables, données fictives de la société VeloLoc (location de vélos électriques).
PostgreSQL 17 et son client graphique **pgAdmin** sont disponibles dans le profil `complet`.

Vous ne travaillez **jamais** directement dans `veloloc` : chaque travail se fait dans une
base de test, nommée `veloloc_t<NN>` (par exemple `veloloc_t05` pour la session 5).

```bash
docker compose up -d     # démarrer MariaDB + Adminer
docker compose ps        # voir l'état des conteneurs
docker compose down      # arrêter (les données persistent)
docker compose down -v   # réinitialiser complètement (efface TOUT, recharge veloloc)
```

Pour ajouter PostgreSQL et pgAdmin :

```bash
docker compose --profile complet up -d       # démarrer les quatre services
docker compose --profile complet stop        # les arrêter (les données persistent)
```

## Connexions (identifiants de lab uniquement)

| Service | Accès | Utilisateur | Mot de passe |
|---------|-------|-------------|--------------|
| Adminer | <http://localhost:8106> | `apprenti` | `m106lab` |
| MariaDB | `localhost:3306` | `apprenti` | `m106lab` |
| PostgreSQL (profil `complet`) | `localhost:5106` | `apprenti` | `m106lab` |
| pgAdmin (profil `complet`) | <http://localhost:5050> | aucun (mode local) | `m106lab` |

Dans Adminer : système **MySQL / MariaDB** (ou **PostgreSQL**), serveur `mariadb`
(ou `postgres`) — le nom du service Docker, pas `localhost`.

L'utilisateur `apprenti` peut créer et supprimer les bases dont le nom commence par
`veloloc` (MariaDB) et il peut créer des bases (PostgreSQL). Le compte `root` (mot de passe
`m106lab`) n'est utile que pour l'administration (S07).

En ligne de commande :

```bash
docker exec -it m106-mariadb mariadb -u apprenti -pm106lab
```

```bash
docker exec -it m106-postgres psql -U apprenti -d veloloc
```

Sous **Git Bash (Windows)**, ajoutez `winpty` devant `docker exec -it …`.

## Contenu de la base `veloloc`

| Table | Rôle | Données sensibles |
|-------|------|-------------------|
| `station` | Gare, Centre, Lac (Centre rattaché à Gare, Lac à Centre) | — |
| `employe` | Personnel de VeloLoc | oui (salaire, AVS) |
| `client` | Clients (24) | oui |
| `modele_velo` | Trois modèles | — |
| `velo` | Parc de 12 vélos | — |
| `location` | 38 locations : 32 terminées, 4 en cours, 2 annulées | — |
| `paiement` | Un paiement par location terminée | oui |
| `entretien` | Interventions sur les vélos | — |

Toutes les données sont **fictives** (noms, numéros AVS `756.1000.…`, permis `PM-…`, adresses
`@example.com`). Ne saisissez jamais de vraies données personnelles dans ce lab.

## Réinitialiser une base de test

```bash
docker exec -it m106-mariadb mariadb -u apprenti -pm106lab -e "DROP DATABASE IF EXISTS veloloc_t05;"
```

`init/` contient les scripts de chargement, exécutés une seule fois au premier démarrage :
`init/mariadb/` et `init/postgres/` (ils ne se rejouent pas sans `docker compose down -v`).
