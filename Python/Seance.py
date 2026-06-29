import csv
import random
from datetime import datetime, timedelta

input_file = "../CSV/Seance_Input.csv"
output_file = "../CSV/Seance_Output.csv"

MAX_LINES = 100

def parse_timestamp(ts):
    return datetime.strptime(ts, "%d/%m/%Y %H:%M")

def safe_float(x):
    try:
        return float(x)
    except:
        return 0.0

rows = []

with open(input_file, "r", encoding="utf-8") as infile:
    reader = csv.DictReader(infile, delimiter=';')

    for row in reader:
        rows.append(row)

rows = rows[:MAX_LINES]

with open(output_file, "w", newline="", encoding="utf-8") as outfile:
    writer = csv.writer(outfile)

    writer.writerow([
        "date_debut",
        "date_fin",
        "distance_parcourue",
        "denivele_positif",
        "vitesse_moyenne",
        "frequence_cardiaque_moyenne",
        "temps_ecoule",
        "id_utilisateur",
        "id_defi",
        "id_categorie"
    ])

    for row in rows:
        try:
            date_debut = parse_timestamp(row["timestamp"])
            temps = int(float(row["elapsed time (s)"]))
            distance = safe_float(row["distance (m)"])
            denivele = safe_float(row["elevation gain (m)"])
            fc = safe_float(row["average heart rate (bpm)"])

            date_fin = date_debut + timedelta(seconds=temps)

            vitesse = distance / temps if temps > 0 else 0

            writer.writerow([
                date_debut.strftime("%Y-%m-%d %H:%M:%S"),
                date_fin.strftime("%Y-%m-%d %H:%M:%S"),
                round(distance, 2),
                round(denivele, 2),
                round(vitesse, 3),
                round(fc, 2),
                temps,
                random.randint(1, 1000),  # id_utilisateur
                random.randint(1, 1000),  # id_defi
                random.randint(1, 15)     # id_categorie
            ])

        except Exception as e:
            continue

print(f"{len(rows)} séances générées (max 1000)")