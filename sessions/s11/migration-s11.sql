-- m106 — Session 11 : commandes à compléter
-- Travaillez dans votre base de test : USE veloloc_t11;  (jamais dans veloloc)
-- Copiez d'abord data/s11/anciennes-locations.csv dans le conteneur (docker cp).

USE veloloc_t11;

-- Exercice 1 : ALTER TABLE client ADD COLUMN casque_taille VARCHAR(3) NOT NULL DEFAULT 'M'
-- (écrivez votre commande ici)

-- Exercice 2 : ALTER TABLE location ADD CONSTRAINT chk_statut CHECK (...)
-- (écrivez votre commande ici)

-- Exercice 3 : CREATE TABLE stg_anciennes_locations (...), puis LOAD DATA LOCAL INFILE
-- (écrivez vos commandes ici)

-- Exercice 4 : STR_TO_DATE sur debut et fin
-- (écrivez votre requête ici)

-- Exercice 5 : CASE de normalisation des statuts, repérer les NULL
-- (écrivez votre requête ici)

-- Exercice 6 : INSERT INTO location SELECT ... (lignes propres uniquement), en transaction
-- (écrivez vos commandes ici)

-- Exercice 7 : tentative d'insérer la ligne 6 avec son statut brut 'en_pause'
-- (écrivez votre commande ici)

-- Exercice 8 : pas de SQL ; rapport écrit dans votre document de session

-- Exercice 9 (défi) : UPDATE client SET casque_taille = CASE ... (par âge)

-- Exercice 10 (défi) : table schema_version, contrôle avant d'appliquer la migration
