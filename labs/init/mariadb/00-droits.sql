-- Droits de l'utilisateur de lab « apprenti » (identifiants de lab uniquement).
-- Il peut créer et supprimer les bases dont le nom commence par « veloloc »
-- (veloloc_t01, veloloc_t07…) : chaque travail se fait dans une base de test,
-- jamais dans la base de référence « veloloc ».
GRANT ALL PRIVILEGES ON `veloloc%`.* TO 'apprenti'@'%';
FLUSH PRIVILEGES;
