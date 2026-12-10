-- m106 — Session 05 : commandes à compléter
-- Travaillez dans votre base de test : USE veloloc_t05;  (jamais dans veloloc)
-- Exécutez chaque commande une par une, pas tout le fichier en bloc.

USE veloloc_t05;

-- Exercice 1 : ROLLBACK sur le paiement n°1 (mode especes -> carte -> especes)
-- (écrivez vos commandes ici, étape par étape)

-- Exercice 2 : COMMIT sur le paiement n°2, vérifié depuis une nouvelle connexion
-- (écrivez vos commandes ici)

-- Exercice 3 : UPDATE vélo n°2, puis INSERT paiement invalide (location_id = 999), puis ROLLBACK
-- (écrivez vos commandes ici)

-- Exercice 4 : pas de SQL, réponse écrite dans votre document de session

-- Exercice 5 : à exécuter dans DEUX connexions séparées (voir consigne)
-- Connexion A : BEGIN; SELECT ... FOR UPDATE;
-- Connexion B : UPDATE ... (observez l'attente)

-- Exercice 6 : SAVEPOINT avant_risque entre deux UPDATE sur paiement n°3 et n°4
-- (écrivez vos commandes ici)

-- Exercice 7 : isolation, à exécuter dans DEUX connexions séparées (voir consigne)
-- Connexion A : BEGIN; SELECT mode FROM paiement WHERE id=7;
-- Connexion B : UPDATE ... ; COMMIT;
-- Connexion A (toujours ouverte) : refaites le SELECT, puis COMMIT, puis refaites le SELECT

-- Exercice 8 : CREATE TABLE au milieu d'une transaction, puis ROLLBACK (paiement n°5)
-- (écrivez vos commandes ici)

-- Exercice 9 (défi) : annulation sécurisée de la location n°34, avec ROW_COUNT()

-- Exercice 10 (défi) : clôture de la location n°35, SAVEPOINT avant le paiement,
-- tentative invalide (location_id=999), ROLLBACK TO, puis le bon paiement
