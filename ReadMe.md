Projet Base de Données — RunTogether

Équipe : 
22116322 AJINOU Abderrahman
22505988 CHABIRA Ahmed Moncef

Role : 
Abderhamane 
1 - Conception (7 tables : utilisateur, suivre, defi, defi_indiv, defi_collectif, participer categorie_sportive)
2 - Requêtes 1–10 
3 - Fichier de remplissage des tables

Ahmed
1 - Conception (8 tables : appartenir, seance, hashtag, etre_tague_par, badge, etre_decrit_par, gangne, invitation)
2 - Requêtes 11–20 
3 - Collecte & nettoyage des CSV
4 - Algorithme de recommandation


Lancement du projet : 
Depuis la racine du dépôt, exécuter les commandes suivantes dans l'ordre :
1 - Se placer dans le bon répertoire
cd Implémentation/
2 - Couper les connexions actives à la base 
psql -d projet_bdd -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = 'projet_bdd' AND pid <> pg_backend_pid();"

Termine toutes les sessions ouvertes sur projet_bdd avant de réinitialiser.

3 - Réinitialiser la base
psql -d projet_bdd -f Reset.sql

4 - Créer les tables
psql -d projet_bdd -f Creation_Table.sql

5 - Remplir les tables
psql -d projet_bdd -f Remplissage_des_tables.sql

6 - Exécuter les requêtes
psql -d projet_bdd -f Requetes.sql

7 - Charger l'algorithme de recommandation
psql -d projet_bdd -f Algo_Recommandation.sql

8 - Tester la recommandation
psql -d projet_bdd -c "SELECT * FROM recommander_defis(1);"

Retourne les défis recommandés pour l'utilisateur avec l'id = 1.

Prérequis
PostgreSQL installé et en cours d'exécution
Base de données projet_bdd créée au préalable :
createdb projet_bdd