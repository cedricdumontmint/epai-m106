-- m106 — Session 01 : fichier de travail
-- Travaillez UNIQUEMENT dans votre base de test veloloc_t01 (jamais dans veloloc).
-- Mode d'emploi : écrivez chaque requête ici, copiez-la dans un client SQL
-- (Adminer ou « mariadb » en ligne de commande), puis notez le résultat en commentaire.
-- Les emplacements « SELECT ...; » sont à remplacer : ils ne s'exécutent pas tels quels.

-- ===== Exercice 2 : base de test =====
-- La base se crée depuis le terminal (commandes de l'exercice 2).
-- Résultat de SHOW TABLES; :
--

-- ===== Exercice 3 : vérifier la copie =====
SELECT DATABASE();
-- Résultat attendu (avant d'exécuter) :
-- À COMPLÉTER : nombre de locations de la base de test
SELECT ...;
-- À COMPLÉTER : nombre de locations de la référence (veloloc.location)
SELECT ...;

-- ===== Exercice 4 : premières interrogations =====
-- À COMPLÉTER : nombre de locations en cours, colonne « en_cours »
-- Résultat attendu :
-- Résultat obtenu :
SELECT ...;

-- À COMPLÉTER : numéros de série des vélos loués
-- Résultat attendu :
-- Résultat obtenu :
SELECT ...;

-- ===== Exercice 5 : structure d'une table =====
DESCRIBE location;
-- Clé primaire :
-- Clés étrangères (colonne -> table) :
-- Colonnes qui acceptent NULL, et pourquoi :

-- ===== Exercice 6 : une ligne par identifiant =====
-- À COMPLÉTER : nom et prénom du client d'identifiant 7
SELECT ...;

-- À COMPLÉTER : numéro de série, kilométrage et statut du vélo « VL-004 »
SELECT ...;
-- Nombre maximal de lignes, et pourquoi :

-- ===== Exercice 7 : données personnelles =====
SELECT table_name, column_name
FROM information_schema.columns
WHERE table_schema = 'veloloc_t01';
-- Données personnelles (table.colonne) :
-- Protection renforcée, et risque en une phrase :

-- ===== Exercice 8 : PostgreSQL (dans psql, pas dans ce client) =====
-- Commandes utilisées :
-- Résultats :

-- ===== Exercice 9 (défi) : cohérence du jeu de données =====
-- a. Répartition des locations
-- b. Un paiement par location terminée (vos requêtes le prouvent-elles ?)
-- c. Vélos loués et vélos des locations en cours

-- ===== Exercice 10 (défi) : clés étrangères dans le catalogue =====
-- À COMPLÉTER : nom, table qui porte la clé, table référencée (information_schema.referential_constraints)
SELECT ...;
-- Colonne concernée pour chaque ligne :
-- Contrainte de l'erreur de la théorie / contrainte récursive / relations non dessinées :
