import csv
import random

input_file = "../CSV/Utilisateurs_Input.csv"
output_file = "../CSV/Utilisateurs_Output.csv"

visibilites = ["public", "buddies", "masque"]

MAX_LINES = 100

with open(input_file, mode='r', encoding='utf-8') as infile, \
     open(output_file, mode='w', newline='', encoding='utf-8') as outfile:
    
    reader = csv.DictReader(infile)
    
    fieldnames = [
        "nom",
        "prenom",
        "email",
        "mot_de_passe",
        "date_inscription",
        "nombre_points",
        "visibilite"
    ]
    
    count = 0
    
    writer = csv.DictWriter(outfile, fieldnames=fieldnames)
    writer.writeheader()
    
    for row in reader:
        if count >= MAX_LINES:
            break

        full_name = row["Name"].strip().split()
        
        prenom = full_name[0]
        nom = full_name[-1] 
        
        age = row["Age"]
        last_login = row["Last_Login"]
        
        email = f"{nom.lower()}.{prenom.lower()}{age}@gmail.com"
        
        mot_de_passe = f"{nom}{prenom}"

        nombre_points = age
        
        date_inscription = last_login
        
        visibilite = random.choice(visibilites)
        
        writer.writerow({
            "nom": nom,
            "prenom": prenom,
            "email": email,
            "mot_de_passe": mot_de_passe,
            "date_inscription": date_inscription,
            "nombre_points": nombre_points,
            "visibilite": visibilite
        })
        count += 1

print("Fichier utilisateur.csv généré avec succès !")