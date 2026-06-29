
--R1 - Les utilisateurs ayant une visibilité public

SELECT id_utilisateur, nom, prenom
FROM Utilisateur
WHERE visibilite = 'public';

--R2 - Les catégories sportives qui commencent par la lettre R

SELECT id_categorie, nom
FROM Categorie_Sportive
WHERE nom like 'R%';

--R3 - Les badges nécessitent plus de 100 points 

SELECT id_badge, nom 
FROM Badge 
WHERE points_requis > 100; 

--R4 - Les défis qui nont pas de date de fin définie 

SELECT id_defi, description
FROM Defi
WHERE date_fin is NULL;

--R5 - Les utilisateurs participent à un défi dans la catégorie "Running" 

SELECT DISTINCT u.id_utilisateur, u.nom, u.prenom
FROM Utilisateur u
JOIN Participer p ON u.id_utilisateur = p.id_utilisateur
JOIN Appartenir a ON p.id_defi = a.id_defi
JOIN Categorie_Sportive c ON a.id_categorie = c.id_categorie
WHERE c.nom = 'Running'; 

--R6 - Les séances qui sont associées à un défi collectif et quel utilisateur les a effectuées 

SELECT id_seance, id_utilisateur
FROM Seance
WHERE id_defi IN (
    SELECT id_defi
    FROM Defi_Collectif
);

--R7 - Les pairs dutilisateurs qui se suivent mutuellement

SELECT u1.id_utilisateur, u1.nom, u1.prenom,
       u2.id_utilisateur, u2.nom, u2.prenom
FROM Utilisateur u1
JOIN Utilisateur u2 ON u1.id_utilisateur < u2.id_utilisateur
JOIN Suivre s1 ON s1.id_utilisateur_01 = u1.id_utilisateur
               AND s1.id_utilisateur_02 = u2.id_utilisateur
JOIN Suivre s2 ON s2.id_utilisateur_01 = u2.id_utilisateur
               AND s2.id_utilisateur_02 = u1.id_utilisateur;

--R8 - Les utilisateurs qui ont plus de points que la moyenne générale 

SELECT id_utilisateur, nom, prenom
FROM Utilisateur
WHERE nombre_points > (SELECT Avg(nombre_points)
                       FROM Utilisateur );

--R9 - Les défis qui nont aucun participant actif 

SELECT id_defi, description
FROM Defi
WHERE id_defi NOT IN (
    SELECT id_defi
    FROM Participer
    WHERE statut_participation = 'actif'
);

--R10 - la distance moyenne parcourue par défi 

SELECT d.id_defi, d.description, AVG(s.distance_parcourue)
FROM Defi d, Seance s
WHERE d.id_defi = s.id_defi
GROUP BY d.id_defi, d.description;

--R11 - Les utilisateurs qui ont participé à tous les défis créés par l'utilisateur 1

SELECT u.id_utilisateur, u.nom, u.prenom
FROM Utilisateur u
WHERE NOT EXISTS (
    SELECT *
    FROM Defi d
    WHERE d.id_createur = 1
    AND NOT EXISTS (
        SELECT *
        FROM Participer p
        WHERE p.id_utilisateur = u.id_utilisateur
        AND p.id_defi = d.id_defi
    )
);

--R12 - Les utilisateurs qui n'ont jamais refusé une invitation 

SELECT u.id_utilisateur, u.nom, u.prenom
FROM Utilisateur u
WHERE NOT EXISTS (
    SELECT *
    FROM Invitation i
    WHERE i.id_recepteur = u.id_utilisateur
    AND i.statut = 'refuse'
);

--R13 - Les utilisateurs qui ont participé à plus de 3 défis 

SELECT u.id_utilisateur, u.nom, u.prenom,
       COUNT(p.id_defi) AS NombreParticipation
FROM Utilisateur u
JOIN Participer p ON u.id_utilisateur = p.id_utilisateur
GROUP BY u.id_utilisateur, u.nom, u.prenom
HAVING COUNT(p.id_defi) > 3;

--R14 - Les hashtags apparaissent dans plus de 2 défis 

CREATE VIEW Vue_NombreDefisParHashtag AS
SELECT h.id_hashtag,
       h.libelle,
       COUNT(e.id_hashtag) AS NombreDefis
FROM Hashtag h, Etre_decrit_par e
WHERE h.id_hashtag = e.id_hashtag
GROUP BY h.id_hashtag, h.libelle;

SELECT *
FROM Vue_NombreDefisParHashtag
WHERE NombreDefis > 2;

--R15 - La moyenne des distances maximales parcourues par utilisateur 

WITH DistancesMaximales AS (
    Select id_utilisateur , Max(distance_parcourue) as distances_maximales
    FROM Seance 
    Group By id_utilisateur
)

Select Avg(distances_maximales) as moyenne_distances_maximales
From DistancesMaximales;

--R16 - Les utilisateurs qui nont gagné aucun badge

SELECT id_utilisateur, nom, prenom
FROM Utilisateur
WHERE id_utilisateur Not In ( SELECT id_utilisateur
                              FROM Gagner );

--R17 - Les utilisateurs qui ont participé à tous les défis collectifs 

SELECT u.id_utilisateur, u.nom, u.prenom
FROM Utilisateur u
WHERE Not Exists ( 
    Select *
    FROM Defi_Collectif c
    WHERE Not Exists ( 
           Select * 
           FROM Participer p
           WHERE c.id_defi = p.id_defi 
           And u.id_utilisateur = p.id_utilisateur)
    );

--R18 - Même requete — version agrégation

SELECT u.id_utilisateur, u.nom, u.prenom
FROM Utilisateur u
JOIN Participer p ON u.id_utilisateur = p.id_utilisateur
JOIN Defi_Collectif dc ON p.id_defi = dc.id_defi
GROUP BY u.id_utilisateur, u.nom, u.prenom
HAVING COUNT(DISTINCT p.id_defi) = (
    SELECT COUNT(*) FROM Defi_Collectif
);

--R19 - Le plus court chemin entre deux utilisateurs via la relation "suivre" pour 5 repetition

WITH RECURSIVE Chemin AS (
    SELECT id_utilisateur_01,
           id_utilisateur_02,
           1 AS niveau
    FROM Suivre
    WHERE id_utilisateur_01 = 1

    UNION ALL

    SELECT c.id_utilisateur_01,
           s.id_utilisateur_02,
           c.niveau + 1
    FROM Suivre s, Chemin c
    WHERE c.id_utilisateur_02 = s.id_utilisateur_01
    AND c.niveau < 5
)

SELECT MIN(niveau)
FROM Chemin
WHERE id_utilisateur_02 = 5;

--R20 - Pour chaque utilisateur, ses 3 séances les plus récentes par catégorie sportive

WITH Classement AS (
    SELECT id_utilisateur,
           id_categorie,
           id_seance,
           date_fin,
           ROW_NUMBER() OVER (
               PARTITION BY id_utilisateur, id_categorie
               ORDER BY date_fin DESC
           ) AS rang
    FROM Seance
)

SELECT id_utilisateur,
       id_categorie,
       id_seance,
       date_fin
FROM Classement
WHERE rang <= 3;
