# Generated synthetic dataset

Fully synthetic, fictional data for the MediVerse 3D demo (replaces Synthea in the app).

```bash
python3 -I datasets/generated/generate.py --out datasets/generated --demo-pack fixtures/reports/demo_pack
python3 -I fixtures/reports/make_fixture_pdfs.py fixtures/reports/demo_pack
```

- `patients.csv` — 1,000 fictional patients (id `GEN-0001`…), sex, birth date, height, weight, blood group, cluster.
- `reports.csv` — exactly 10,000 reports (ultrasound, lab panel, echocardiogram, angiography, ECG, CT, pathology, other) with full report text.
- `findings.csv` — structured findings with verbatim evidence quotes (every quote appears in its report text).
- `fixtures/reports/demo_pack/` — the 3 hero patients' held-back "upcoming" reports (JSON + PDF) to add live in the demo.

Clusters: healthy, fatty liver (increasing / stable / decreasing reported grade), enzymes only, reduced EF (stable / changing), coronary narrowing (LAD / RCA), mixed liver + heart, oncology localized, suspected nodule later resolved, noisy (unsupported text, missing dates).
Deterministic (`--seed`, default 42). Names are invented; any resemblance to real people is coincidental.
