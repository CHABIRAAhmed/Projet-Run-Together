
--Utilisateur
\copy Utilisateur(nom,prenom,email,mot_de_passe,date_inscription,nombre_points,visibilite) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Utilisateurs.csv' CSV HEADER;

--Suivre
\copy Suivre(id_utilisateur_01,id_utilisateur_02) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Suivre.csv' CSV HEADER;

--Defi
\copy Defi(description,date_debut,date_fin,distance_objectif,denivele_objectif,popularite,id_createur) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Defis.csv' CSV HEADER;

--Defi Individuel
\copy Defi_Individuel(id_defi) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Defi_Individuel.csv' CSV HEADER;

--Defi Collectif
\copy Defi_Collectif(id_defi, capacite_maximale) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Defi_Collectif.csv' CSV HEADER;

--Participer
\copy Participer(id_utilisateur,id_defi,statut_participation) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Participer.csv' CSV HEADER;

--Categorie Sportive
\copy Categorie_Sportive(nom, id_parent) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Categorie_Sportive.csv' CSV HEADER;

--Appartenir
\copy Appartenir(id_defi, id_categorie) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Appartenir.csv' CSV HEADER;

--Seance
\copy Seance(date_debut, date_fin, distance_parcourue, denivele_positif, vitesse_moyenne, frequence_cardiaque_moyenne, temps_ecoule, id_utilisateur, id_defi, id_categorie) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Seance.csv' CSV HEADER;

--Hashtag
\copy Hashtag(libelle) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Hashtag.csv' CSV HEADER;

--Etre_tague_par
\copy Etre_tague_par(id_seance, id_hashtag) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Etre_tague_par.csv' CSV HEADER;

--Etre_decrit_par
\copy Etre_decrit_par(id_defi, id_hashtag) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Etre_decrit_par.csv' CSV HEADER;

--Badge
\copy Badge(nom, points_requis) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Badge.csv' CSV HEADER;

--Gagner
\copy Gagner(id_utilisateur, id_badge) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Gagner.csv' CSV HEADER;

--Invitation
\copy Invitation(date_envoi, statut, id_envoyeur, id_recepteur, id_defi) FROM '/Users/chabiraah/Desktop/Projet_Bases_de_Données_BD6/CSV/Invitation.csv' CSV HEADER;




