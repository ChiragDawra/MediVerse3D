#!/usr/bin/env python3
"""Extract a tiny, real subset of the Synthea CSV sample for MediVerse 3D.

Usage (standard library only):
    python3 -I datasets/synthea/extract_subset.py \
        ~/Desktop/synthea_sample_data_csv_latest datasets/synthea/subset

Rules:
- Rows are copied verbatim from the Synthea CSVs (no values are invented or edited).
- Only the selected fictional patients are kept.
- Identity-like columns (SSN, driver's licence, passport, street address, lat/lon,
  income) are dropped even though Synthea data is synthetic.
- Observations are limited to liver-panel, lipid and cardiac-related LOINC codes.
  These are laboratory/vital-sign observations, NOT imaging or pathology reports.
"""

import csv
import os
import sys

SELECTED_PATIENTS = [
    # Repeated ALT/AST liver panels + lipid panels, living.
    "e3615b56-2b1a-5851-15df-f62117e0d5cd",
    # Seven left-ventricular ejection fraction observations.
    "985924a5-69ff-9c3b-9532-f6d7adbffad3",
    # Living female patient; synthetic oncology demo reports are assigned to her.
    "58f37490-01a9-612b-1c95-e1f83c5cab6a",
]

OBSERVATION_CODES = {
    # Liver panel (laboratory)
    "1742-6",  # ALT
    "1920-8",  # AST
    "6768-6",  # Alkaline phosphatase
    "1975-2",  # Bilirubin total (serum)
    "1751-7",  # Albumin
    # Lipids (laboratory)
    "2093-3",  # Cholesterol
    "2571-8",  # Triglyceride
    "18262-6",  # LDL
    "2085-9",  # HDL
    # Cardiac-related
    "10230-1",  # LVEF
    "33762-6",  # NT-proBNP
    "89579-7",  # Troponin I hs
    "8867-4",  # Heart rate
    "8480-6",  # Systolic BP
    "8462-4",  # Diastolic BP
}

PATIENT_COLUMNS = [
    "Id", "BIRTHDATE", "DEATHDATE", "PREFIX", "FIRST", "LAST", "GENDER",
    "CITY", "STATE",
]


def main(src: str, dst: str) -> None:
    os.makedirs(dst, exist_ok=True)
    wanted = set(SELECTED_PATIENTS)

    with open(os.path.join(src, "patients.csv"), newline="") as f:
        patients = [r for r in csv.DictReader(f) if r["Id"] in wanted]
    missing = wanted - {p["Id"] for p in patients}
    if missing:
        sys.exit(f"Selected patients missing from patients.csv: {sorted(missing)}")
    with open(os.path.join(dst, "patients.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=PATIENT_COLUMNS)
        w.writeheader()
        for p in patients:
            w.writerow({k: p[k] for k in PATIENT_COLUMNS})

    encounter_ids = set()
    with open(os.path.join(src, "conditions.csv"), newline="") as f:
        reader = csv.DictReader(f)
        conditions = [r for r in reader if r["PATIENT"] in wanted]
        cond_fields = reader.fieldnames
    with open(os.path.join(dst, "conditions.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=cond_fields)
        w.writeheader()
        w.writerows(conditions)
    encounter_ids.update(r["ENCOUNTER"] for r in conditions)

    with open(os.path.join(src, "observations.csv"), newline="") as f:
        reader = csv.DictReader(f)
        observations = [
            r for r in reader
            if r["PATIENT"] in wanted and r["CODE"] in OBSERVATION_CODES
        ]
        obs_fields = reader.fieldnames
    with open(os.path.join(dst, "observations.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=obs_fields)
        w.writeheader()
        w.writerows(observations)
    encounter_ids.update(r["ENCOUNTER"] for r in observations)

    enc_keep = ["Id", "START", "STOP", "PATIENT", "ENCOUNTERCLASS", "CODE",
                "DESCRIPTION", "REASONCODE", "REASONDESCRIPTION"]
    with open(os.path.join(src, "encounters.csv"), newline="") as f:
        encounters = [r for r in csv.DictReader(f) if r["Id"] in encounter_ids]
    with open(os.path.join(dst, "encounters.csv"), "w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=enc_keep)
        w.writeheader()
        for r in encounters:
            w.writerow({k: r[k] for k in enc_keep})

    print(f"patients={len(patients)} conditions={len(conditions)} "
          f"observations={len(observations)} encounters={len(encounters)}")


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(os.path.expanduser(sys.argv[1]), sys.argv[2])
