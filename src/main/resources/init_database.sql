-- Création de la base de données
CREATE DATABASE IF NOT EXISTS `biblio` DEFAULT CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `biblio`;

-- Table Personne
CREATE TABLE `Personne` (
  `IDPERS` int(11) NOT NULL,
  `NOM` varchar(25) DEFAULT NULL,
  `PRENOM` varchar(25) DEFAULT NULL,
  `EMAIL` varchar(80) DEFAULT NULL,
  `ADRESSE` varchar(100) DEFAULT NULL,
  `TELEPHONE` decimal(8,0) DEFAULT NULL,
  `LOGIN` varchar(20) DEFAULT NULL,
  `PASS` varchar(8) DEFAULT NULL,
  `TYPE` varchar(20) DEFAULT 'ETUDIANT'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Table Livre
CREATE TABLE `Livre` (
  `ISBN` varchar(20) NOT NULL,
  `TITRE` varchar(100) DEFAULT NULL,
  `AUTEURS` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Table ETUDIANT
CREATE TABLE `ETUDIANT` (
  `IDETUD` int(11) NOT NULL,
  `CLASSE` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Table ENSEIGNANT
CREATE TABLE `ENSEIGNANT` (
  `IDENS` int(11) NOT NULL,
  `GRADE` varchar(30) DEFAULT NULL,
  `DEPARTEMENT` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Table RESERVATION
CREATE TABLE `RESERVATION` (
  `IDRES` int(11) NOT NULL,
  `DATERES` datetime DEFAULT NULL,
  `ISBN` varchar(20) NOT NULL,
  `IDPERS` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Table EMPRUNT
CREATE TABLE `EMPRUNT` (
  `IDEMP` int(11) NOT NULL,
  `DATEEMP` datetime DEFAULT NULL,
  `DATERETOUR` datetime DEFAULT NULL,
  `IDRES` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- Contraintes de clés primaires
ALTER TABLE `Personne`
  ADD PRIMARY KEY (`IDPERS`);

ALTER TABLE `Livre`
  ADD PRIMARY KEY (`ISBN`);

ALTER TABLE `ETUDIANT`
  ADD PRIMARY KEY (`IDETUD`);

ALTER TABLE `ENSEIGNANT`
  ADD PRIMARY KEY (`IDENS`);

ALTER TABLE `RESERVATION`
  ADD PRIMARY KEY (`IDRES`),
  ADD KEY `fk_RESERVATION_Livre1` (`ISBN`),
  ADD KEY `fk_RESERVATION_Personne1` (`IDPERS`);

ALTER TABLE `EMPRUNT`
  ADD PRIMARY KEY (`IDEMP`),
  ADD KEY `fk_EMPRUNT_RESERVATION1` (`IDRES`);

-- Contraintes de clés étrangères
ALTER TABLE `ETUDIANT`
  ADD CONSTRAINT `fk_ETUDIANT_Personne` FOREIGN KEY (`IDETUD`) REFERENCES `Personne` (`IDPERS`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `ENSEIGNANT`
  ADD CONSTRAINT `fk_ENSEIGNANT_Personne1` FOREIGN KEY (`IDENS`) REFERENCES `Personne` (`IDPERS`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `RESERVATION`
  ADD CONSTRAINT `fk_RESERVATION_Livre1` FOREIGN KEY (`ISBN`) REFERENCES `Livre` (`ISBN`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_RESERVATION_Personne1` FOREIGN KEY (`IDPERS`) REFERENCES `Personne` (`IDPERS`) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE `EMPRUNT`
  ADD CONSTRAINT `fk_EMPRUNT_RESERVATION1` FOREIGN KEY (`IDRES`) REFERENCES `RESERVATION` (`IDRES`) ON DELETE CASCADE ON UPDATE CASCADE;

-- Insertion des données
INSERT INTO `Personne` (`IDPERS`, `NOM`, `PRENOM`, `EMAIL`, `ADRESSE`, `TELEPHONE`, `LOGIN`, `PASS`, `TYPE`) VALUES
(1, 'Admin', 'System', 'admin@biblio.com', '123 Admin Street', 12345678, 'admin', 'azertyui', 'ADMIN'),
(2, 'ben mbarek', 'monir', 'monir@gmail.com', '13 zan9et halfaouine', 55242555, 'monir', 'azertyui', 'BIBLIOCATAIRE'),
(3, 'fallahi', 'hamza', 'hamza@gmail.com', '13 zan9et beb souika', 88787654, 'hamza', 'azertyui', 'ETUDIANT'),
(4, 'hbib', 'ahmed', 'ahmed@gmail.com', '13 zan9et el khadhra', 77890676, 'ahmed', 'azertyui', 'ENSEIGNANT');

INSERT INTO `Livre` (`ISBN`, `TITRE`, `AUTEURS`) VALUES
('978-0134685991', 'Effective Java', 'Joshua Bloch'),
('978-0201633610', 'Design Patterns: Elements of Reusable Object-Oriented Software', 'Gang of Four'),
('978-0262033848', 'Introduction to Algorithms', 'Cormen, Leiserson, Rivest, Stein'),
('978-0596007126', 'Head First Design Patterns', 'Freeman & Freeman');

INSERT INTO `ETUDIANT` (`IDETUD`, `CLASSE`) VALUES
(3, 'L2 info');

INSERT INTO `ENSEIGNANT` (`IDENS`, `GRADE`, `DEPARTEMENT`) VALUES
(4, '2', 'info');