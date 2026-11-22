# Synthea subset

Source: `synthea_sample_data_csv_latest.zip` (Synthea synthetic 100-patient CSV sample, ~11 MB zip / 134 MB unzipped). All people are fictional.

- `raw/` — unzipped `patients.csv`, `conditions.csv`, `observations.csv`, `encounters.csv` (git-ignored; other CSVs from the zip were not kept).
- `subset/` — output of `extract_subset.py`; this is what the server seeds into PostgreSQL.

Regenerate:

```bash
mkdir -p datasets/synthea/raw && unzip -o ~/Desktop/synthea_sample_data_csv_latest.zip patients.csv conditions.csv observations.csv encounters.csv -d datasets/synthea/raw
python3 -I datasets/synthea/extract_subset.py datasets/synthea/raw datasets/synthea/subset
```

Selected patients (joined by `PATIENT` / `Id`):

| Synthea Id | Name in CSV | Why |
|---|---|---|
| `e3615b56-2b1a-5851-15df-f62117e0d5cd` | Orval846 Runolfsdottir785 (living) | 53 ALT/AST liver panels, 146 lipid panels, BP/HR |
| `985924a5-69ff-9c3b-9532-f6d7adbffad3` | Rolf983 Wilderman619 (died 2020-11-27) | 7 LVEF observations, NT-proBNP, troponin |
| `58f37490-01a9-612b-1c95-e1f83c5cab6a` | Larraine124 Barrows492 (living) | Synthetic oncology demo reports are assigned to her |

Subset size: 3 patients, 352 conditions, 1318 observations (15 LOINC codes), 273 encounters.

Rules:
- Rows are copied verbatim. Identity-like columns (SSN, licence, passport, address, lat/lon, income) are dropped.
- These are laboratory and vital-sign observations, **not** imaging or pathology reports. They are never used to activate disease-specific 3D overlays.
- The synthetic reports in `fixtures/reports/` were written separately and explicitly assigned to these patients; they are not derived from Synthea rows.
- The server seeder (`backend/mediverse_server/lib/src/services/synthea_seeder.dart`) is idempotent (unique indexes + `ignoreConflicts`). If `subset/` is missing it seeds a patient named `TEMPORARY TEST FIXTURE (not Synthea)` instead.
