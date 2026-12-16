DROP DATABASE IF EXISTS arena212_db;

CREATE DATABASE arena212_db;

USE arena212;

CREATE TABLE
    jeux (
        id_jeu INT AUTO_INCREMENT PRIMARY KEY,
        titre_jeu VARCHAR(50) NOT NULL UNIQUE,
        genre ENUM (
            'FPS',
            'Sport',
            'Combat',
            'Battle Royale',
            'Course',
            'MOBA'
        ) NOT NULL,
        platforme_jeu ENUM ('PC', 'Console', 'Mobile')
    );

CREATE TABLE
    joueurs (
        id INT AUTO_INCREMENT PRIMARY KEY,
        pseudo VARCHAR(50) NOT NULL UNIQUE,
        nom_complet VARCHAR(50) NOT NULL,
        email VARCHAR(255) NOT NULL UNIQUE,
        ville VARCHAR(50) NOT NULL,
        date_naissance DATE,
        date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP
    );

CREATE TABLE
    tournois (
        id INT AUTO_INCREMENT PRIMARY KEY,
        nom_tournoi VARCHAR(50) NOT NULL,
        id_jeu INT NOT NULL,
        ville_tournoi VARCHAR(50) NOT NULL,
        date_tournoi DATE NOT NULL,
        prize_pool DECIMAL(10, 2) DEFAULT 0 CHECK (prize_pool >= 0),
        statut_tournoi ENUM ('a_venir', 'en_cours', 'termine') DEFAULT 'a_venir',
        CONSTRAINT fk_tournois_jeux FOREIGN KEY (id_jeu) REFERENCES jeux (id_jeu) ON DELETE RESTRICT
    );

CREATE TABLE
    inscriptions (
        id_joueur INT NOT NULL,
        id_tournoi INT NOT NULL,
        date_inscription DATETIME DEFAULT CURRENT_TIMESTAMP,
        classement_final int DEFAULT NULL CHECK (classement_final >= 0),
        point_gagnes int DEFAULT 0 CHECK (point_gagnes >= 0),
        CONSTRAINT fk_inscriptions_joueurs FOREIGN KEY (id_joueur) REFERENCES joueurs (id) ON DELETE CASCADE,
        CONSTRAINT fk_inscriptions_tournois FOREIGN KEY (id_tournoi) REFERENCES tournois (id) ON DELETE CASCADE,
        PRIMARY KEY (id_joueur, id_tournoi)
    );