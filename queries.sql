USE arena212_db;

-- LIRE

-- Je veux voir tous les joueurs.
-- SELECT * FROM joueurs;

-- Je veux voir le pseudo et la ville de chaque joueur.
-- SELECT pseudo,ville FROM joueurs;

-- Je veux voir la liste des villes, sans doublon.
-- SELECT DISTINCT ville FROM joueurs;

-- Filter:

-- Je veux voir les tournois à venir.
-- SELECT * FROM tournois WHERE statut_tournoi = 'a_venir'

-- Je veux voir les joueurs de Casablanca et de Rabat en une seule requête.
-- SELECT * FROM joueurs WHERE ville IN ('Casablanca','Rabat');

-- Je veux voir les tournois dont le prize pool dépasse 5 000 DH.
-- SELECT * FROM tournois WHERE prize_pool >= 5000;

-- Je veux voir les tournois de décembre 2026.
-- SELECT * FROM tournois WHERE date_tournoi BETWEEN '2026-12-01' AND '2026-12-31';

-- Je cherche les joueurs dont le pseudo contient « king ».
-- SELECT * FROM joueurs WHERE pseudo LIKE '%p%';

-- Niveau 3 — Trier et limiter;

-- Je veux voir les tournois du plus récent au plus ancien.
-- SELECT * FROM tournois ORDER BY date_tournoi DESC;

-- Je veux voir le top 3 des plus gros prize pools.
-- SELECT * FROM tournois ORDER BY prize_pool DESC LIMIT 3;

-- Je veux voir les 5 derniers joueurs inscrits sur la plateforme.
-- SELECT * FROM inscriptions ORDER BY date_inscription DESC LIMIT 5;

-- Niveau 4 — Calculer;
-- Je veux connaître le nombre total de joueurs.
-- SELECT COUNT(*) FROM joueurs;

-- Je veux connaître le prize pool total, moyen, minimum et maximum.
-- SELECT AVG(prize_pool), MIN(prize_pool) , MAX(prize_pool) FROM tournois;

-- Je veux savoir combien de joueurs sont inscrits au tournoi n°1.
-- SELECT COUNT(id_joueur) FROM inscriptions WHERE id_tournoi = 1;

-- Niveau 5 — Regrouper;
-- Je veux connaître le nombre de joueurs par ville.
