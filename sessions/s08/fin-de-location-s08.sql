-- m106 — Session 08 : commandes à compléter
-- Travaillez dans votre base de test : USE veloloc_t08;  (jamais dans veloloc)
-- Exécutez chaque transaction une par une, pas tout le fichier en bloc.

USE veloloc_t08;

-- Exercice 1 : fin de location n°33 (vélo 2, fin 2026-11-20 11:00, paiement 24.00 carte)
-- (écrivez vos commandes ici)

-- Exercice 2 : tentative de re-clôture de la location n°33, ROW_COUNT(), ROLLBACK
-- (écrivez vos commandes ici)

-- Exercice 3 : fin de location n°34 (vélo 6, fin 2026-11-21 12:00, paiement 30.00 especes)
-- (écrivez vos commandes ici)

-- Exercice 4 : UPDATE groupé, vélos kilometrage > 2000 et statut <> 'entretien'
-- (écrivez vos commandes ici)

-- Exercice 5 : DELETE groupé, locations annulee avant 2026-11-01
-- (écrivez vos commandes ici)

-- Exercice 6 : tentative de clôturer la location n°1 (déjà terminee), ROLLBACK complet
-- (écrivez vos commandes ici)

-- Exercice 7 : fin de location n°35 (vélo 10, fin 2026-11-22 13:30, paiement 27.00 carte)
-- (écrivez vos commandes ici)

-- Exercice 8 : vérification (statut, COUNT(*) par statut ; COUNT(*) sur paiement)

-- Exercice 9 (défi) : fin de location n°36 avec SAVEPOINT avant le paiement

-- Exercice 10 (défi) : rapport de contrôle final (LEFT JOIN location/paiement, IS NULL)
