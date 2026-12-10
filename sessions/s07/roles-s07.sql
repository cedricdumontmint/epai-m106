-- m106 — Session 07 : commandes à compléter
-- Exécutez ces commandes en tant qu'administrateur (apprenti), sur veloloc_t07.
-- Les connexions avec u_accueil / u_compta / u_technique se font séparément (voir consignes).

USE veloloc_t07;

-- Exercice 1 : rôle r_accueil (client, velo en SELECT ; location en SELECT+UPDATE)
-- et utilisateur u_accueil

-- Exercice 2 : pas de nouvelle commande ; testez SELECT * FROM employe; avec u_accueil

-- Exercice 3 : rôle r_compta (client en SELECT par colonne : id, nom, prenom)

-- Exercice 4 : vue v_client_public (id, nom, prenom), GRANT SELECT à r_accueil

-- Exercice 5 : REVOKE UPDATE ON location FROM r_accueil

-- Exercice 6 : REVOKE r_accueil FROM 'u_accueil'@'%'  (le rôle entier, pas un privilège)

-- Exercice 7 : SHOW GRANTS FOR r_compta;

-- Exercice 8 : GRANT SELECT (id, nom, prenom, role_metier) ON employe TO r_gestion

-- Exercice 9 (défi) : rôles r_gestion et r_technique, avec leurs utilisateurs

-- Exercice 10 (défi) : GRANT r_gestion TO 'u_accueil'@'%' ; SET DEFAULT ROLE r_gestion ...
