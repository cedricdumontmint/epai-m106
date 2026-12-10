# Concept de sécurité des données — VeloLoc

> Gabarit de la session 6. Une page environ. Aucune syntaxe SQL ici : les décisions
> techniques (rôles, `GRANT`) sont pour la session 7.

## 1. Données à protéger

_Reprenez vos réponses des exercices 1 et 2 : quelles tables et colonnes contiennent des
données personnelles ? Y a-t-il des données sensibles au sens légal (normalement : non) ?_

## 2. Acteurs et rôles métier

_Reprenez l'exercice 3 : les quatre rôles (`accueil`, `gestion`, `comptabilite`,
`technique`), leur tâche principale, et les données dont chacun a besoin pour l'accomplir._

## 3. Moindre privilège : qui a besoin de quoi

_Reprenez le tableau de l'exercice 4 : une ligne par rôle, une colonne par donnée ou table
sensible, oui/non, et une justification métier pour chaque refus._

## 4. Mesures prévues

_Décrivez en deux ou trois phrases ce que la session 7 mettra en place pour appliquer ce
concept : des rôles techniques par rôle métier, des droits limités par table ou par colonne,
une vue pour masquer certaines colonnes. Pas de syntaxe SQL — seulement l'intention._
