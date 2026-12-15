USE arena212_db;
INSERT INTO jeux(id_jeu,titre_jeu,genre,platforme_jeu)
VALUES
(1,'Valorant','FPS','PC'),
(2,'FIFA24','Sport','Console'),
(3,'Fortnite','Battle Royale','PC'),
(4,'PUBG','Battle Royale','Mobile'),
(5,'CS2','FPS','PC'),
(6,'Mario Kart','Course','Console');

INSERT INTO joueurs(id,pseudo,nom_complet,email,ville,date_naissance)
VALUES
(1,'Npcwithissues', 'Ilyass Zeroual', 'Iyass@gmail.com', 'Marrakech', '2001-07-22'),
(2,'DarkWolf', 'Youssef Benali', 'youssef@gmail.com', 'Casablanca', '2001-08-22'),
(3,'NinjaPro', 'Omar Alaoui', 'omar@gmail.com', 'Rabat', '2003-01-10'),
(4,'FireStorm', 'Hamza Idrissi', 'hamza@gmail.com', 'Fes', '2000-11-03'),
(5,'Ghost99', 'Mehdi Tazi', 'mehdi@gmail.com', 'Tangier', '2002-07-19'),
(6,'SniperX', 'Karim Berrada', 'karim@gmail.com', 'Agadir', '2001-04-25');

INSERT INTO tournois(id,nom_tournoi,id_jeu,ville_tournoi,date_tournoi,prize_pool,statut_tournoi)
VALUES
(1,'Valorant Masters', 1, 'Marrakech', '2026-12-20', 5000.00, 'termine'),
(2,'FIFA Championship', 2, 'Casablanca', '2026-12-22', 3000.00, 'en_cours'),
(3,'Fortnite Cup', 3, 'Rabat', '2026-12-25', 2500.00, 'a_venir'),
(4,'PUBG Challenge', 4, 'Fes', '2026-12-27', 2000.00, 'en_cours'),
(5,'CS2 Tournament', 5, 'Tangier', '2026-12-29', 4000.00, 'termine'),
(6,'Mario Kart League', 6, 'Agadir', '2026-12-30', 1500.00, 'en_cours');


INSERT INTO inscriptions(id_joueur, id_tournoi, date_inscription, classement_final, point_gagnes)
VALUES
(1, 1, '2026-12-10 10:00:00', 1, 100),
(2, 2, '2026-12-11 11:30:00', 2, 80),
(3, 3, '2026-12-12 09:15:00', 3, 60),
(4, 4, '2026-12-13 14:00:00', NULL, 0),
(5, 5, '2026-12-14 16:20:00', 1, 100),
(6, 6, '2026-12-15 12:00:00', NULL, 0);