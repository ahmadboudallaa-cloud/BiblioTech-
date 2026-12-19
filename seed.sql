
INSERT INTO Adherents
(nom, prenom, email, tel, date_inscription, statut)
VALUES
('Alami', 'Youssef', 'youssef@gmail.com', '0611111111', '2025-01-10', 'actif'),
('Bennani', 'Sara', 'sara@gmail.com', '0622222222', '2025-02-15', 'actif'),
('Karimi', 'Omar', 'omar@gmail.com', '0633333333', '2025-03-20', 'actif'),
('Idrissi', 'Salma', 'salma@gmail.com', '0644444444', '2025-04-12', 'actif'),
('Amrani', 'Hamza', 'hamza@gmail.com', '0655555555', '2025-05-05', 'actif'),
('Tazi', 'Nadia', 'nadia@gmail.com', '0666666666', '2025-06-18', 'suspendu'),
('Fassi', 'Mehdi', 'mehdi@gmail.com', '0677777777', '2025-07-22', 'actif'),
('Rami', 'Imane', 'imane@gmail.com', '0688888888', '2025-08-09', 'actif'),
('Saidi', 'Anas', 'anas@gmail.com', '0699999999', '2025-09-14', 'actif'),
('Mansouri', 'Lina', 'lina@gmail.com', '0600000000', '2025-10-25', 'actif');



INSERT INTO Categories (libelle, description)
VALUES
('Roman', 'Romans litteraires et classiques'),
('Informatique', 'Programmation et informatique'),
('Science-fiction', 'Romans de science-fiction'),
('Histoire', 'Livres historiques'),
('Developpement personnel', 'Livres de developpement personnel');



INSERT INTO ouvrages
(titre, auteur, ISBN, anne_publication, nbr_exemplaire)
VALUES
('Le Petit Prince', 'Antoine de Saint-Exupery', '9782070612758', 1943, 5),
('L Etranger', 'Albert Camus', '9782070360024', 1942, 4),
('Les Miserables', 'Victor Hugo', '9782253096344', 1862, 3),
('L Alchimiste', 'Paulo Coelho', '9782290006547', 1988, 4),
('1984', 'George Orwell', '9780451524935', 1949, 6),
('Clean Code', 'Robert C. Martin', '9780132350884', 2008, 3),
('Harry Potter', 'J.K. Rowling', '9780747532699', 1997, 5),
('Le Vieil Homme et la Mer', 'Ernest Hemingway', '9782070360031', 1952, 3),
('L Art de la guerre', 'Sun Tzu', '9782080712001', 500, 2),
('Les Fleurs du mal', 'Charles Baudelaire', '9782253003822', 1857, 4),
('Pere riche pere pauvre', 'Robert Kiyosaki', '9781637740543', 1997, 5),
('Sapiens', 'Yuval Noah Harari', '9782226257017', 2011, 4),
('Python pour les debutants', 'John Smith', '9781234567890', 2020, 3),
('JavaScript moderne', 'David Martin', '9781234567891', 2022, 4),
('Introduction aux bases de donnees', 'Marc Dupont', '9781234567892', 2021, 3),
('Dune', 'Frank Herbert', '9780441172719', 1965, 5),
('Fondation', 'Isaac Asimov', '9780553293357', 1951, 4),
('Le Comte de Monte-Cristo', 'Alexandre Dumas', '9782253098003', 1844, 3),
('Une breve histoire du temps', 'Stephen Hawking', '9780553380163', 1988, 4),
('L Homme qui voulait etre heureux', 'Laurent Gounelle', '9782266182725', 2008, 3);


INSERT INTO Ouvrages_Categorie (id_ouvrages, id_categorie)
VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 5),
(5, 3),
(6, 2),
(7, 3),
(8, 1),
(9, 4),
(10, 1),
(11, 5),
(12, 4),
(13, 2),
(14, 2),
(15, 2),
(16, 3),
(17, 3),
(18, 1),
(19, 4),
(20, 5);

INSERT INTO Prets (
    id_adherent,
    id_ouvrage,
    date_sortie,
    date_retour_prevue,
    date_retour_reelle
)
VALUES
(1, 1, '2026-10-01', '2026-10-15', '2026-10-12'),
(2, 2, '2026-10-05', '2026-10-19', '2026-10-18'),
(3, 3, '2026-10-10', '2026-10-24', '2026-10-20'),
(4, 4, '2026-10-01', '2026-10-15', '2026-10-22'),
(5, 5, '2026-10-08', '2026-10-22', '2026-11-02'),
(1, 6, '2026-11-01', '2026-11-15', '2026-11-25'),
(2, 3, '2026-12-05', '2026-12-20', NULL),
(3, 7, '2026-12-10', '2026-12-24', NULL),
(4, 8, '2026-11-20', '2026-12-04', NULL),
(5, 9, '2026-11-25', '2026-12-09', NULL);
