
--Suppresion des tables
drop table if exists Etre_tague_par cascade;
drop table if exists Etre_decrit_par cascade;
drop table if exists Appartenir cascade;
drop table if exists Participer cascade;
drop table if exists Gagner cascade;
drop table if exists Invitation cascade;
drop table if exists Seance cascade;
drop table if exists Defi_Collectif cascade;
drop table if exists Defi_Individuel cascade;
drop table if exists Defi cascade;
drop table if exists Hashtag cascade;
drop table if exists Badge cascade;
drop table if exists Categorie_Sportive cascade;
drop table if exists Suivre cascade;
drop table if exists Utilisateur cascade;

--Creation Utilisateur 
create table Utilisateur(
	id_utilisateur SERIAL PRIMARY KEY,
       	nom VarChar(100),
       	prenom  VarChar(100),
       	email VARCHAR(150) Not Null,
       	mot_de_passe VARCHAR(255) Not Null,
       	date_inscription DATE DEFAULT CURRENT_DATE, 
	    nombre_points INT Default 0,
       	visibilite VARCHAR(20) CHECK (visibilite IN ('public', 'buddies', 'masque'))
);

--Creation Suivre
create table Suivre (
    id_utilisateur_01 INT,
    id_utilisateur_02 INT,
    PRIMARY KEY (id_utilisateur_01, id_utilisateur_02),
    FOREIGN KEY (id_utilisateur_01) REFERENCES Utilisateur(id_utilisateur) ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur_02) REFERENCES Utilisateur(id_utilisateur) ON DELETE CASCADE
);

--Creation Défi
create table Defi (
    id_defi SERIAL PRIMARY KEY,
    description TEXT,
    date_debut DATE DEFAULT CURRENT_DATE,
    date_fin DATE,
    distance_objectif FLOAT,
    denivele_objectif FLOAT,
    popularite FLOAT DEFAULT 0,
    id_createur INT,
    FOREIGN KEY (id_createur) REFERENCES Utilisateur(id_utilisateur)
);

--Creation Défi Individuel
create table Defi_Individuel (
    id_defi INT PRIMARY KEY,
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi) ON DELETE CASCADE
);

--Creation Défi Collectif
create table Defi_Collectif (
    id_defi INT PRIMARY KEY,
    capacite_maximale INT,
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi) ON DELETE CASCADE
);

--Creation Participer
create table Participer (
    id_utilisateur INT,
    id_defi INT,
    statut_participation VARCHAR(20),
    PRIMARY KEY (id_utilisateur, id_defi),
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateur(id_utilisateur) ON DELETE CASCADE,
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi) ON DELETE CASCADE,
    CHECK (statut_participation IN ('actif', 'non_actif'))
);

--Creation Catégorie Sportive
create table Categorie_Sportive (
    id_categorie SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    id_parent INT,
    FOREIGN KEY (id_parent) REFERENCES Categorie_Sportive(id_categorie)
);

--Creation Appartenir
create table Appartenir (
    id_defi INT,
    id_categorie INT,
    PRIMARY KEY (id_defi, id_categorie),
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi) ON DELETE CASCADE,
    FOREIGN KEY (id_categorie) REFERENCES Categorie_Sportive(id_categorie) ON DELETE CASCADE
);

--Creation Seance
create table Seance (
    id_seance SERIAL PRIMARY KEY,
    date_debut TIMESTAMP,
    date_fin TIMESTAMP,
    distance_parcourue FLOAT,
    denivele_positif FLOAT,
    vitesse_moyenne FLOAT,
    frequence_cardiaque_moyenne FLOAT,
    temps_ecoule INT,
    id_utilisateur INT,
    id_defi INT,
    id_categorie INT,
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateur(id_utilisateur),
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi),
    FOREIGN KEY (id_categorie) REFERENCES Categorie_Sportive(id_categorie)
);

--Creation Hashtag
create table Hashtag (
    id_hashtag SERIAL PRIMARY KEY,
    libelle VARCHAR(100) UNIQUE
);

--Creation Etre Tagué Par
create table Etre_tague_par (
    id_seance INT,
    id_hashtag INT,
    PRIMARY KEY (id_seance, id_hashtag),
    FOREIGN KEY (id_seance) REFERENCES Seance(id_seance) ON DELETE CASCADE,
    FOREIGN KEY (id_hashtag) REFERENCES Hashtag(id_hashtag) ON DELETE CASCADE
);

--Creation Etre Decrit Par
create table Etre_decrit_par (
    id_defi INT,
    id_hashtag INT,
    PRIMARY KEY (id_defi, id_hashtag),
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi) ON DELETE CASCADE,
    FOREIGN KEY (id_hashtag) REFERENCES Hashtag(id_hashtag) ON DELETE CASCADE
);

--Creation Badge
create table Badge (
    id_badge SERIAL PRIMARY KEY,
    nom VARCHAR(100),
    points_requis INT
);

--Creation Gagner 
create table Gagner (
    id_utilisateur INT,
    id_badge INT,
    PRIMARY KEY (id_utilisateur, id_badge),
    FOREIGN KEY (id_utilisateur) REFERENCES Utilisateur(id_utilisateur) ON DELETE CASCADE,
    FOREIGN KEY (id_badge) REFERENCES Badge(id_badge) ON DELETE CASCADE
);

--Creation Invitation
create table Invitation (
    id_invitation SERIAL PRIMARY KEY,
    date_envoi DATE,
    statut VARCHAR(50),
    id_envoyeur INT,
    id_recepteur INT,
    id_defi INT,
    FOREIGN KEY (id_envoyeur) REFERENCES Utilisateur(id_utilisateur),
    FOREIGN KEY (id_recepteur) REFERENCES Utilisateur(id_utilisateur),
    FOREIGN KEY (id_defi) REFERENCES Defi(id_defi),
    CHECK (statut IN ('en_attente', 'accepte', 'refuse'))
);

