

USE bibliotech;



-- Afficher tous les ouvrages
SELECT * FROM ouvrages;

--  Afficher tous les adhérents
SELECT * FROM Adherents;

--  Afficher les adhérents actifs
SELECT *
FROM Adherents
WHERE statut = 'actif';

-- Afficher les ouvrages du plus récent au plus ancien
SELECT *
FROM ouvrages
ORDER BY anne_publication DESC;


--  Afficher les cinq ouvrages les plus récents
SELECT *
FROM ouvrages
ORDER BY anne_publication DESC
LIMIT 5;




--Afficher les ouvrages avec leurs catégories
SELECT
    o.id,
    o.titre,
    o.auteur,
    c.libelle AS categorie
FROM ouvrages AS o
INNER JOIN Ouvrages_Categorie AS oc
    ON o.id = oc.id_ouvrages
INNER JOIN Categories AS c
    ON oc.id_categorie = c.id_categories
ORDER BY o.titre;

-- Afficher les prêts avec le nom de l'adhérent et le titre de l'ouvrage
SELECT
    p.id_prets,
    CONCAT(a.nom, ' ', a.prenom) AS adherent,
    o.titre AS ouvrage,
    p.date_sortie,
    p.date_retour_prevue,
    p.date_retour_reelle
FROM Prets AS p
INNER JOIN Adherents AS a
    ON p.id_adherent = a.id_adherent
INNER JOIN ouvrages AS o
    ON p.id_ouvrage = o.id
ORDER BY p.date_sortie DESC;

-- Afficher les ouvrages qui n'ont jamais été empruntés
SELECT
    o.id,
    o.titre,
    o.auteur
FROM ouvrages AS o
LEFT JOIN Prets AS p
    ON o.id = p.id_ouvrage
WHERE p.id_prets IS NULL;

--Afficher les prêts en retard et non encore retournés
SELECT
    p.id_prets,
    CONCAT(a.nom, ' ', a.prenom) AS adherent,
    o.titre AS ouvrage,
    p.date_sortie,
    p.date_retour_prevue
FROM Prets AS p
INNER JOIN Adherents AS a
    ON p.id_adherent = a.id_adherent
INNER JOIN ouvrages AS o
    ON p.id_ouvrage = o.id
WHERE p.date_retour_prevue < CURDATE()
  AND p.date_retour_reelle IS NULL
ORDER BY p.date_retour_prevue ASC;



-- Compter le nombre total d'adhérents
SELECT COUNT(*) AS total_adherents
FROM Adherents;

-- Compter le nombre d'ouvrages dans chaque catégorie
SELECT
    c.libelle,
    COUNT(oc.id_ouvrages) AS nombre_ouvrages
FROM Categories AS c
LEFT JOIN Ouvrages_Categorie AS oc
    ON c.id_categories = oc.id_categorie
GROUP BY c.id_categories, c.libelle
ORDER BY nombre_ouvrages DESC;

-- Afficher les adhérents ayant effectué plus d'un prêt
SELECT
    a.id_adherent,
    a.nom,
    a.prenom,
    COUNT(p.id_prets) AS nombre_prets
FROM Adherents AS a
INNER JOIN Prets AS p
    ON a.id_adherent = p.id_adherent
GROUP BY a.id_adherent, a.nom, a.prenom
HAVING COUNT(p.id_prets) > 1
ORDER BY nombre_prets DESC;

-- Afficher les cinq ouvrages les plus empruntés
SELECT
    o.id,
    o.titre,
    COUNT(p.id_prets) AS nombre_emprunts
FROM ouvrages AS o
INNER JOIN Prets AS p
    ON o.id = p.id_ouvrage
GROUP BY o.id, o.titre
ORDER BY nombre_emprunts DESC
LIMIT 5;

--  Calculer le nombre moyen de prêts par adhérent
SELECT AVG(statistiques.nombre_prets) AS moyenne_prets_par_adherent
FROM (
    SELECT
        a.id_adherent,
        COUNT(p.id_prets) AS nombre_prets
    FROM Adherents AS a
    LEFT JOIN Prets AS p
        ON a.id_adherent = p.id_adherent
    GROUP BY a.id_adherent
) AS statistiques;

--Afficher les catégories contenant plus de trois ouvrages
SELECT
    c.libelle,
    COUNT(oc.id_ouvrages) AS nombre_ouvrages
FROM Categories AS c
INNER JOIN Ouvrages_Categorie AS oc
    ON c.id_categories = oc.id_categorie
GROUP BY c.id_categories, c.libelle
HAVING COUNT(oc.id_ouvrages) > 3;






-- Rechercher un adhérent par son email
SELECT *
FROM Adherents
WHERE email = 'sara@gmail.com';

--  Consulter l'historique des prêts d'un adhérent
SELECT
    p.id_prets,
    o.titre AS ouvrage,
    p.date_sortie,
    p.date_retour_prevue,
    p.date_retour_reelle
FROM Prets AS p
INNER JOIN ouvrages AS o
    ON p.id_ouvrage = o.id
WHERE p.id_adherent = 1
ORDER BY p.date_sortie DESC;



--  Modifier le statut d'un adhérent
UPDATE Adherents
SET statut = 'suspendu'
WHERE id_adherent = 1;

--  Modifier le nombre d'exemplaires d'un ouvrage
UPDATE ouvrages
SET nbr_exemplaire = 10
WHERE id = 1;

--Modifier le titre et l'auteur d'un ouvrage
UPDATE ouvrages
SET
    titre = 'SQL pour les débutants',
    auteur = 'Ahmed Benali'
WHERE id = 1;

--Enregistrer le retour d'un ouvrage
UPDATE Prets
SET date_retour_reelle = CURDATE()
WHERE id_prets = 10
  AND date_retour_reelle IS NULL;



--  Supprimer un prêt
DELETE FROM Prets
WHERE id_prets = 10;

-- Supprimer les associations d'un ouvrage, puis l'ouvrage.

DELETE FROM Ouvrages_Categorie
WHERE id_ouvrages = 20;

DELETE FROM ouvrages
WHERE id = 20;

-- Supprimer les associations d'une catégorie, puis la catégorie.
DELETE FROM Ouvrages_Categorie
WHERE id_categorie = 5;

DELETE FROM Categories
WHERE id_categories = 5;

-- Supprimer les prêts d'un adhérent, puis l'adhérent.
DELETE FROM Prets
WHERE id_adherent = 10;

DELETE FROM Adherents
WHERE id_adherent = 10;




-- Vérifier le nombre de prêts enregistrés
SELECT COUNT(*) AS total_prets
FROM Prets;

-- Afficher les prêts encore en cours
SELECT
    p.id_prets,
    CONCAT(a.nom, ' ', a.prenom) AS adherent,
    o.titre AS ouvrage,
    p.date_retour_prevue
FROM Prets AS p
INNER JOIN Adherents AS a
    ON p.id_adherent = a.id_adherent
INNER JOIN ouvrages AS o
    ON p.id_ouvrage = o.id
WHERE p.date_retour_reelle IS NULL
ORDER BY p.date_retour_prevue ASC;
