USE arena212_db;

INSERT INTO
    jeux (id_jeu, titre_jeu, genre, platforme_jeu)
VALUES
    (1, 'Valorant', 'FPS', 'PC'),
    (2, 'FIFA24', 'Sport', 'Console'),
    (3, 'Fortnite', 'Battle Royale', 'PC'),
    (4, 'PUBG', 'Battle Royale', 'Mobile'),
    (5, 'CS2', 'FPS', 'PC'),
    (6, 'Mario Kart', 'Course', 'Console');

INSERT INTO
    joueurs (
        id,
        pseudo,
        nom_complet,
        email,
        ville,
        date_naissance
    )
VALUES
    (
        1,
        'Npcwithissues',
        'Ilyass Zeroual',
        'Iyass@gmail.com',
        'Marrakech',
        '2001-07-22'
    ),
    (
        2,
        'DarkWolf',
        'Youssef Benali',
        'youssef@gmail.com',
        'Casablanca',
        '2001-08-22'
    ),
    (
        3,
        'NinjaPro',
        'Omar Alaoui',
        'omar@gmail.com',
        'Rabat',
        '2003-01-10'
    ),
    (
        4,
        'FireStorm',
        'Hamza Idrissi',
        'hamza@gmail.com',
        'Fes',
        '2000-11-03'
    ),
    (
        5,
        'Ghost99',
        'Mehdi Tazi',
        'mehdi@gmail.com',
        'Tangier',
        '2002-07-19'
    ),
    (
        6,
        'SniperX',
        'Karim Berrada',
        'karim@gmail.com',
        'Agadir',
        '2001-04-25'
    ),
    (
        7,
        'Simson',
        'Jawad Samir',
        'jawad@gmail.com',
        'Taza',
        '2000-07-15'
    ),
    (
        8,
        'BlevX',
        'Walid Dehbi',
        'walid@gmail.com',
        'Kenitra',
        '1998-01-05'
    ),
    (
        9,
        'Phoenix',
        'Anas Amrani',
        'anas@gmail.com',
        'Marrakech',
        '2002-05-17'
    ),
    (
        10,
        'Titan',
        'Bilal Mansouri',
        'bilal@gmail.com',
        'Casablanca',
        '2000-10-30'
    ),
    (
        11,
        'Viper',
        'Sami Idrissi',
        'sami@gmail.com',
        'Rabat',
        '2001-12-14'
    ),
    (
        12,
        'Blaze',
        'Reda Saidi',
        'reda@gmail.com',
        'Fes',
        '2003-04-03'
    ),
    (
        13,
        'Reaper',
        'Ayoub Lahlou',
        'ayoub@gmail.com',
        'Tangier',
        '2002-07-11'
    ),
    (
        14,
        'Venom',
        'Nabil Kabbaj',
        'nabil@gmail.com',
        'Agadir',
        '2000-12-08'
    ),
    (
        15,
        'Rogue',
        'Ilyas Toumi',
        'ilyas@gmail.com',
        'Taza',
        '2003-02-19'
    ),
    (
        16,
        'Ace',
        'Zakaria Naciri',
        'zakaria@gmail.com',
        'Kenitra',
        '2001-09-21'
    ),
    (
        17,
        'Storm',
        'Adam Bennani',
        'adam@gmail.com',
        'Marrakech',
        '2002-05-17'
    ),
    (
        18,
        'Legend',
        'Soufiane Rami',
        'soufiane@gmail.com',
        'Casablanca',
        '2003-04-03'
    ),
    (
        19,
        'Newbie01',
        'Mounir Zahra',
        'mounir@gmail.com',
        'Rabat',
        '2004-06-16'
    ),
    (
        20,
        'Newbie02',
        'Fouad Karim',
        'fouad@gmail.com',
        'Fes',
        '2004-09-27'
    );

INSERT INTO
    tournois (
        id,
        nom_tournoi,
        id_jeu,
        ville_tournoi,
        date_tournoi,
        prize_pool,
        statut_tournoi
    )
VALUES
    (
        1,
        'Valorant Masters',
        1,
        'Marrakech',
        '2026-12-20',
        5000.00,
        'termine'
    ),
    (
        2,
        'FIFA Championship',
        2,
        'Casablanca',
        '2026-12-22',
        3000.00,
        'en_cours'
    ),
    (
        3,
        'Fortnite Cup',
        3,
        'Rabat',
        '2026-12-25',
        2500.00,
        'a_venir'
    ),
    (
        4,
        'PUBG Challenge',
        4,
        'Fes',
        '2026-12-27',
        2000.00,
        'en_cours'
    ),
    (
        5,
        'CS2 Tournament',
        5,
        'Tangier',
        '2026-12-29',
        4000.00,
        'termine'
    ),
    (
        6,
        'Mario Kart League',
        6,
        'Agadir',
        '2026-12-30',
        1500.00,
        'en_cours'
    ),
    (
        7,
        'Rocket League Cup',
        1,
        'Taza',
        '2026-11-15',
        1800.00,
        'termine'
    ),
    (
        8,
        'Winter Gaming Festival',
        2,
        'Kenitra',
        '2026-10-20',
        3500.00,
        'a_venir'
    );

INSERT INTO
    inscriptions (
        id_joueur,
        id_tournoi,
        date_inscription,
        classement_final,
        point_gagnes
    )
VALUES
    (1, 1, '2026-12-10 10:00:00', 1, 100),
    (2, 2, '2026-12-11 11:30:00', NULL, 0),
    (3, 3, '2026-12-12 09:15:00', NULL, 0),
    (4, 4, '2026-12-13 14:00:00', NULL, 0),
    (5, 5, '2026-12-14 16:20:00', 1, 100),
    (6, 6, '2026-12-15 12:00:00', NULL, 0),
    -- Tournament 1: termine
    (7, 1, '2026-12-10 10:30:00', 2, 80),
    (8, 1, '2026-12-10 11:00:00', 3, 60),
    (9, 1, '2026-12-10 11:30:00', 4, 40),
    (10, 1, '2026-12-10 12:00:00', 5, 20),
    (11, 1, '2026-12-10 12:30:00', 6, 10),
    -- Tournament 2: en_cours
    (7, 2, '2026-12-11 12:00:00', NULL, 0),
    (8, 2, '2026-12-11 12:30:00', NULL, 0),
    (9, 2, '2026-12-11 13:00:00', NULL, 0),
    (10, 2, '2026-12-11 13:30:00', NULL, 0),
    (11, 2, '2026-12-11 14:00:00', NULL, 0),
    (12, 2, '2026-12-11 14:30:00', NULL, 0),
    -- Tournament 3: a_venir
    (7, 3, '2026-12-12 10:00:00', NULL, 0),
    (8, 3, '2026-12-12 10:30:00', NULL, 0),
    (9, 3, '2026-12-12 11:00:00', NULL, 0),
    (10, 3, '2026-12-12 11:30:00', NULL, 0),
    (11, 3, '2026-12-12 12:00:00', NULL, 0),
    -- Tournament 4: en_cours
    (12, 4, '2026-12-13 14:30:00', NULL, 0),
    (13, 4, '2026-12-13 15:00:00', NULL, 0),
    (14, 4, '2026-12-13 15:30:00', NULL, 0),
    (15, 4, '2026-12-13 16:00:00', NULL, 0),
    (16, 4, '2026-12-13 16:30:00', NULL, 0),
    -- Tournament 5: termine
    (12, 5, '2026-12-14 17:00:00', 2, 80),
    (13, 5, '2026-12-14 17:30:00', 3, 60),
    (14, 5, '2026-12-14 18:00:00', 4, 40),
    (15, 5, '2026-12-14 18:30:00', 5, 20),
    (16, 5, '2026-12-14 19:00:00', 6, 10),
    -- Tournament 6: en_cours
    (17, 6, '2026-12-15 13:00:00', NULL, 0),
    (18, 6, '2026-12-15 13:30:00', NULL, 0),
    -- Tournament 7: termine
    (17, 7, '2026-11-10 10:00:00', 1, 100),
    (18, 7, '2026-11-10 10:30:00', 2, 80),
    (3, 7, '2026-11-10 11:00:00', 3, 60),
    -- Tournament 8: a_venir
    (12, 8, '2026-10-15 10:00:00', NULL, 0),
    (13, 8, '2026-10-15 10:30:00', NULL, 0);