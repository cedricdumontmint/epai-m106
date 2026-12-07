-- m106 — Session 02 : fichier de travail
-- Travaillez UNIQUEMENT dans votre base de test (jamais dans veloloc).
-- Consignes : remplacez chaque « SELECT ...; » par votre requête, puis exécutez-la.
-- Écrivez le résultat attendu en commentaire AVANT d'exécuter.

-- MariaDB : la ligne suivante choisit la base de test.
-- PostgreSQL : supprimez-la et connectez-vous directement à veloloc_t02.
USE veloloc_t02;

-- ===== Exercice 1 : vélos d'au moins 2000 km =====
-- Résultat attendu : ...
-- À COMPLÉTER : id, numero_serie, kilometrage ; trié par kilometrage croissant
SELECT ...;

-- ===== Exercice 2 : vélos des stations 1 et 3, hors entretien =====
-- Résultat attendu : ...
-- À COMPLÉTER : id, numero_serie, station_id, statut ; IN et <> ; trié par numero_serie
SELECT ...;

-- ===== Exercice 3 : vélos loués ou en entretien à la Gare (station 1) =====
-- Version SANS parenthèses : nombre de lignes obtenu : ...
SELECT ...;

-- Prédiction (nombre de lignes de la version corrigée) : ...
-- Version AVEC parenthèses :
SELECT ...;

-- ===== Exercice 4 : locations du 1er au 5 octobre 2026 =====
-- Prédiction : la location 28 (5 octobre, 10 h) est-elle comptée par BETWEEN ? ...
-- À COMPLÉTER : compter avec BETWEEN (alias n_between)
SELECT ...;

-- À COMPLÉTER : compter avec >= et < (alias n_correct)
SELECT ...;

-- Explication de l'écart : ...

-- ===== Exercice 5 : motifs de texte =====
-- À COMPLÉTER : nom et prenom des clients avec un « a » en 2e position (attendu : 6 lignes)
SELECT ...;

-- À COMPLÉTER : nom et prenom des clients dont le nom commence par M (attendu : 2 lignes)
SELECT ...;

-- À COMPLÉTER : même requête avec 'm%'
-- Résultat MariaDB : ...   Résultat PostgreSQL : ...   Explication : ...
SELECT ...;

-- ===== Exercice 6 : valeurs absentes =====
-- À COMPLÉTER : id, nom, prenom des clients sans téléphone (attendu : 5 lignes)
SELECT ...;

-- À COMPLÉTER : locations dont la station de retour n'est pas 1 (alias n_hors_gare)
-- Version avec <> seul : résultat obtenu : ...
SELECT ...;

-- Version corrigée, locations sans station de retour comprises (attendu : 30)
SELECT ...;

-- À COMPLÉTER : id, debut, statut des locations sans date de fin
-- Nombre de lignes et statuts observés : ...
SELECT ...;

-- ===== Exercice 7 : valeurs distinctes =====
-- À COMPLÉTER : stations distinctes de la table velo (attendu : 3 lignes)
SELECT ...;

-- À COMPLÉTER : modes de paiement distincts (attendu : 2 lignes)
SELECT ...;

-- À COMPLÉTER : stations de retour distinctes de la table location
-- Nombre de lignes et explication : ...
SELECT ...;

-- ===== Exercice 8 : tournée de contrôle par station =====
-- À COMPLÉTER : numero_serie, station_id, kilometrage ; station croissante,
--               puis vélos les plus usés d'abord ; 5 lignes
SELECT ...;

-- ===== Exercice 9 (défi) : page 2 d'un rapport de locations =====
-- Étape 1 (sans LIMIT ni OFFSET) : id obtenus : ...
SELECT ...;

-- Étape 2 : id attendus en page 2 : ...
SELECT ...;

-- ===== Exercice 10 (défi) : liste de clients à relancer =====
-- À COMPLÉTER : nés de 1990 à 1999, téléphone renseigné, nom ni A ni B ;
--               nom de Z à A ; 3 lignes
SELECT ...;

-- BETWEEN convient-il ici ? Pourquoi ? ...
