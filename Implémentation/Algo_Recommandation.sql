CREATE OR REPLACE FUNCTION recommander_defis(id_user INT)
RETURNS TABLE (id_defi INT, score FLOAT) AS $$

DECLARE
    dist_moy FLOAT;
    deni_moy FLOAT;

BEGIN
    SELECT AVG(distance_parcourue), AVG(denivele_positif)
    INTO dist_moy, deni_moy
    FROM Seance
    WHERE id_utilisateur = id_user;

    RETURN QUERY
    SELECT d.id_defi,
           (1 / (1 + ABS(d.denivele_objectif - deni_moy)) * 0.4 +
            1 / (1 + ABS(d.distance_objectif - dist_moy)) * 0.4 +
            d.popularite * 0.2) AS score
    FROM Defi d
    WHERE d.id_defi NOT IN (
       SELECT p.id_defi FROM Participer p WHERE p.id_utilisateur = id_user
    )
    AND d.date_fin >= CURRENT_DATE
    ORDER BY score DESC
    LIMIT 10;

END;
$$ LANGUAGE plpgsql;














