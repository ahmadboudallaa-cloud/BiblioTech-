CREATE TABLE IF NOT EXISTS ouvrages (
id INT PRIMARY KEY AUTO_INCREMENT,
titre VARCHAR(100) NOT NULL,
auteur VARCHAR(100) NOT NULL,
ISBN VARCHAR(20) UNIQUE,
anne_publication YEAR NOT NULL,
nbr_exemplaire INT NOT NULL
);
CREATE TABLE IF NOT EXISTS Adherents (
    id_adherent INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    tel VARCHAR(20),
    date_inscription DATE NOT NULL,
    statut VARCHAR(20) NOT NULL
);
CREATE TABLE IF NOT EXISTS Categories (
    id_categories INT PRIMARY KEY AUTO_INCREMENT,
    description TEXT,
    libelle VARCHAR(100) NOT NULL
);
CREATE TABLE IF NOT EXISTS Prets (
    id_prets INT PRIMARY KEY AUTO_INCREMENT,
    id_adherent INT NOT NULL,
    id_ouvrage INT NOT NULL,
    date_sortie DATE NOT NULL,
    date_retour_prevue DATE NOT NULL,
    date_retour_reelle DATE,

    FOREIGN KEY (id_adherent) REFERENCES Adherents(id_adherent),
    FOREIGN KEY (id_ouvrage) REFERENCES ouvrages(id_ouvrages)
);
CREATE TABLE IF NOT EXISTS Ouvrages_Categorie (
    id INT PRIMARY KEY AUTO_INCREMENT,
    id_ouvrages INT NOT NULL,
    id_categorie INT NOT NULL,

    FOREIGN KEY (id_ouvrages) REFERENCES Ouvrages(id_ouvrages),
    FOREIGN KEY (id_categorie) REFERENCES Categories(id_categories),

    UNIQUE (id_ouvrages, id_categorie)
);