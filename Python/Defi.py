import csv
import random
from datetime import datetime, timedelta

input_file = "../CSV/Defis.csv"
output_file = "../CSV/Defis_Output.csv"

MAX_LINES = 100

def clean_int(value):
    try:
        return int(float(str(value).replace(",", ".")))
    except:
        return 0

def clean_float(value):
    try:
        return float(str(value).replace(",", "."))
    except:
        return 0.0

def generate_future_date():
    start = datetime(2025, 12, 31)
    end = datetime(2026, 12, 31)
    delta = end - start
    return start + timedelta(days=random.randint(0, delta.days))

rows_out = []

with open(input_file, "r", encoding="latin-1") as f: 
    reader = csv.DictReader(f)

    print("Colonnes détectées :", reader.fieldnames)  

    for row in reader:
        if len(rows_out) >= MAX_LINES:
            break

        name = row.get("Nome da atividade", "").strip()
        distance = clean_float(row.get("DistÃ¢ncia", 0))
        elevation = clean_float(row.get("Ganho de elevaÃ§Ã£o", 0))

        if not name:
            continue

        date_debut = generate_future_date()
        duration_days = random.randint(3, 14)
        date_fin = date_debut + timedelta(days=duration_days)

        distance_objectif = distance * random.randint(2, 5)

        if distance_objectif == 0:
            distance_objectif = random.randint(5, 50)

        popularite = round(random.uniform(0, 1), 2)
        id_createur = random.randint(1, 1000)

        description = f"Défi {round(distance_objectif)} km en {duration_days} jours"

        rows_out.append({
            "description": description,
            "date_debut": date_debut.strftime("%Y-%m-%d"),
            "date_fin": date_fin.strftime("%Y-%m-%d"),
            "distance_objectif": distance_objectif,
            "denivele_objectif": elevation,
            "popularite": popularite,
            "id_createur": id_createur
        })


with open(output_file, "w", newline="", encoding="utf-8") as f:
    writer = csv.DictWriter(f, fieldnames=[
        "description",
        "date_debut",
        "date_fin",
        "distance_objectif",
        "denivele_objectif",
        "popularite",
        "id_createur"
    ])
    
    writer.writeheader()
    writer.writerows(rows_out)

print(f"{len(rows_out)} défis générés correctement")