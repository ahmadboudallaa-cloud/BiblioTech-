📚 Bibliotech — Gestion d'une médiathèque
Présentation du projet
Bibliotech est une base de données relationnelle conçue pour gérer les activités d'une médiathèque.

Le projet consiste à analyser un besoin métier, concevoir un modèle de données (ERD), créer une base de données SQL et préparer des requêtes permettant de consulter et de manipuler les informations.

La base permet notamment de gérer :
- Les ouvrages et leurs informations.
- Les adhérents et leur statut.
- Les catégories des ouvrages.
- Les prêts, les dates de sortie et les retours.
- Les statistiques utiles au suivi de l'activité de la médiathèque.
Objectifs
- Concevoir un modèle relationnel adapté au besoin métier.
- Identifier les entités, les attributs, les clés et les cardinalités.
- Implémenter la base avec MySQL ou MariaDB.
- Garantir la cohérence des données grâce aux contraintes SQL.
- Insérer un jeu de données de test réaliste.
- Créer des requêtes de recherche, d'affichage, de jointure et de statistiques.
- Versionner le travail avec Git et GitHub.
Technologies utilisées
- SGBD : MySQL / MariaDB
- Langage : SQL
- Outil de gestion : phpMyAdmin ou terminal MySQL
- Modélisation : ERD
- Versionnement : Git et GitHub
Structure du projet
Bibliotech/
│
├── schema.sql       # Création de la base et des tables
├── seed.sql         # Insertion des données de test
├── queries.sql      # Requêtes d'affichage, CRUD et statistiques
├── README.md        # Documentation du projet
│
└── docs/
    ├── erd.png      # Schéma relationnel exporté (à ajouter)
    └── tests/       # Captures ou journal des tests (à ajouter)
Les fichiers erd.png et les éléments du dossier docs/tests/ sont à ajouter si tu les as exportés ou préparés.

Modèle de données
La base de données bibliotech contient cinq tables principales :
Table	Rôle
ouvrages	Stocke les informations des ouvrages.
Adherents	Stocke les informations des adhérents.
Categories	Contient les catégories disponibles.
Prets	Enregistre les prêts et les retours.
Ouvrages_Categorie	Table pivot entre les ouvrages et les catégories.
Relations
- Un adhérent peut effectuer plusieurs prêts : Adherents (1) — (N) Prets.
- Un ouvrage peut apparaître dans plusieurs prêts : ouvrages (1) — (N) Prets.
- Un ouvrage peut appartenir à plusieurs catégories et une catégorie peut contenir plusieurs ouvrages : ouvrages (N) — (N) Categories.
- La relation N:N est gérée par la table pivot Ouvrages_Categorie.
Installation et exécution
Prérequis
- MySQL ou MariaDB installé localement.
- Un client SQL : terminal MySQL, phpMyAdmin ou MySQL Workbench.
- Git pour récupérer le projet.
1. Cloner le dépôt
git clone URL_DU_DEPOT
cd Bibliotech
Remplace URL_DU_DEPOT par l'adresse HTTPS de ton dépôt GitHub.
2. Créer la structure de la base
Dans le terminal MySQL :
SOURCE chemin/vers/schema.sql;
Cette étape crée la base bibliotech et ses tables.
3. Insérer les données de test
USE bibliotech;
SOURCE chemin/vers/seed.sql;
Le script seed.sql insère les adhérents, les catégories, les ouvrages, leurs associations et les prêts de test.
4. Exécuter les requêtes
SOURCE chemin/vers/queries.sql;
Le fichier queries.sql contient les requêtes de consultation, de recherche, de jointure, de statistiques et les opérations CRUD.
Adapte les chemins SOURCE à l'emplacement réel des fichiers sur ta machine. Tu peux aussi ouvrir et exécuter chaque fichier depuis phpMyAdmin ou MySQL Workbench.

Contenu de queries.sql
Les requêtes sont organisées par catégories :
Partie	Contenu
Affichage	SELECT, WHERE, ORDER BY, LIMIT
Jointures	INNER JOIN et LEFT JOIN
Statistiques	COUNT, AVG, GROUP BY et HAVING
CREATE	Ajouter des adhérents, ouvrages, catégories et prêts
READ	Consulter et rechercher des informations
UPDATE	Modifier les données et enregistrer un retour
DELETE	Supprimer des prêts, ouvrages, catégories et adhérents
Les requêtes permettent notamment de :
- Rechercher un ouvrage par son titre.
- Afficher les ouvrages avec leurs catégories.
- Consulter les prêts avec les informations des adhérents et des ouvrages.
- Identifier les ouvrages jamais empruntés.
- Afficher les prêts en retard.
- Compter les ouvrages par catégorie.
- Identifier les adhérents ayant effectué plusieurs prêts.
- Trouver les ouvrages les plus empruntés.
Contraintes et intégrité des données
La structure utilise notamment :
- PRIMARY KEY pour identifier chaque enregistrement.
- FOREIGN KEY pour relier les tables.
- NOT NULL pour rendre certains champs obligatoires.
- UNIQUE pour éviter les doublons d'ISBN et d'email.
- Une contrainte UNIQUE sur le couple ouvrage/catégorie dans la table pivot.
À compléter selon la version finale de schema.sql : les contraintes DEFAULT, CHECK et les règles ON DELETE CASCADE / ON DELETE RESTRICT doivent être ajoutées et testées si elles ne figurent pas encore dans le script.
Jeu de données de test
Le script seed.sql fournit des données de démonstration :
- 10 adhérents.
- 20 ouvrages.
- 5 catégories.
- Les associations entre ouvrages et catégories.
- Des prêts avec des retours effectués et des prêts encore en cours.
À vérifier avant la livraison : le brief demande au minimum 15 prêts. Compléter le jeu de données avec au moins 5 prêts supplémentaires si le fichier seed.sql contient toujours seulement 10 prêts.
Tests manuels
Avant la livraison, vérifier les points suivants :
- [ ] La base et les tables se créent sans erreur.
- [ ] Le script d'alimentation s'exécute correctement.
- [ ] Les clés étrangères ne permettent pas d'insérer des références inexistantes.
- [ ] L'ISBN et l'email ne peuvent pas être dupliqués.
- [ ] Les requêtes SELECT et les jointures retournent les résultats attendus.
- [ ] Les statistiques avec GROUP BY et HAVING fonctionnent.
- [ ] Les requêtes UPDATE modifient les bonnes lignes.
- [ ] Les suppressions respectent les relations entre les tables.
- [ ] Les contraintes DEFAULT et CHECK sont testées si elles sont définies.
- [ ] Au moins 15 prêts sont présents dans le jeu de test.
Ajouter dans docs/tests/ les captures d'écran ou un journal indiquant les requêtes testées, les résultats obtenus et les éventuelles erreurs corrigées.
Livrables
- Schéma ERD exporté en PNG ou PDF.
- schema.sql : création de la base et des tables.
- seed.sql : alimentation de la base.
- queries.sql : requêtes SQL documentées.
- README.md : documentation et instructions d'installation.
- Captures du schéma et journal de tests.
- Dépôt GitHub avec des commits réguliers.
- Kanban mis à jour.
Auteur
Ahmed Boudallaa

Projet individuel réalisé dans le cadre d'un exercice de modélisation relationnelle et d'implémentation SQL.
Bibliotech — Une base de données organisée pour une gestion efficace de médiathèque.