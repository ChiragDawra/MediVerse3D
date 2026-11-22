#!/usr/bin/env python3
"""Generate the MediVerse 3D synthetic dataset (1,000 patients, exactly 10,000 reports).

    python3 -I datasets/generated/generate.py --out datasets/generated \
        --demo-pack fixtures/reports/demo_pack

Everything is fictional. Every evidence quote is a sentence of its report text,
so the server's verbatim-quote check passes. Standard library only; deterministic.
"""

import argparse
import csv
import json
import os
import random
from datetime import date, timedelta

HEADER = ("SYNTHETIC REPORT - fictional patient, generated for the MediVerse 3D demo. "
          "Not a real medical record.")
TOTAL_PATIENTS = 1000
TOTAL_REPORTS = 10000
LAST_DATE = date(2026, 11, 1)

FIRST_F = ["Ava", "Mira", "Lena", "Nora", "Isla", "Zara", "Tara", "Elena", "Priya", "Sofia",
           "Hana", "Leila", "Maya", "Ines", "Clara", "Asha", "Freya", "Yuna", "Rhea", "Amara",
           "Naomi", "Ivy", "Kiara", "Lucia", "Meera", "Selin", "Tessa", "Anika", "Elsa", "Noor"]
FIRST_M = ["Rohan", "Arjun", "Leo", "Omar", "Kai", "Mateo", "Ethan", "Ravi", "Noah", "Elias",
           "Kenji", "Tomas", "Aarav", "Felix", "Hugo", "Ilan", "Jonah", "Karan", "Luca", "Milo",
           "Nikhil", "Oscar", "Pablo", "Ryan", "Samir", "Theo", "Vikram", "Yusuf", "Zane", "Dev"]
LAST = ["Sterling", "Iyer", "Ortiz", "Kapoor", "Nakamura", "Haddad", "Okafor", "Lindqvist",
        "Moreau", "Rossi", "Fischer", "Novak", "Chandra", "Silva", "Petrov", "Larsen",
        "Mendez", "Quinn", "Varga", "Dubois", "Kowalski", "Arora", "Bianchi", "Costa",
        "Delgado", "Eriksen", "Farouk", "Garcia", "Hoffman", "Ito", "Jansen", "Kim",
        "Laurent", "Mahler", "Nair", "Olsen", "Park", "Reyes", "Sato", "Tanaka"]
BLOOD = ["O+", "O-", "A+", "A-", "B+", "B-", "AB+", "AB-"]

CLUSTERS = [  # (name, weight)
    ("healthy", 20), ("fatty_liver_increasing", 10), ("fatty_liver_stable", 8),
    ("fatty_liver_decreasing", 7), ("enzymes_only", 10), ("ef_reduced_stable", 8),
    ("ef_changing", 7), ("cad", 7), ("mixed_liver_heart", 10), ("oncology_localized", 6),
    ("suspected_resolved", 4), ("noisy", 3),
]

STEATOSIS_DESC = {
    "I": "Mild diffuse increase in hepatic echogenicity.",
    "II": "Diffuse increase in hepatic echogenicity with partial obscuration of the portal vein walls.",
    "III": "Marked increase in hepatic echogenicity with poor visualization of the diaphragm.",
}


def finding(code, category, organ, quote, status="reported", part=None, method=None,
            grade=None, stage=None, laterality=None, site=None, meas=None):
    f = {"category": category, "organ": organ, "part": part, "finding_code": code,
         "diagnostic_status": status, "laterality": laterality, "site_description": site,
         "reported_grade": grade, "reported_stage": stage, "method": method,
         "evidence": {"quote": quote, "page": 1}}
    if meas:
        name, value, unit, ref = meas
        f["measurement"] = {"name": name, "value": value, "unit": unit, "reference_range": ref}
    return f


# ---------- report builders: return (type, title, lines, findings) ----------

def ultrasound(span, grade=None):
    q1 = f"The liver measures {span:.1f} cm in craniocaudal span."
    lines = ["Examination: Ultrasound abdomen.", "Findings: " + q1]
    fs = [finding("liver_span", "liver", "liver", q1, part="liver", method="ultrasound",
                  meas=("Liver span (craniocaudal)", round(span, 1), "cm", None))]
    if grade:
        q2 = f"Impression: Grade {grade} fatty infiltration of liver."
        lines += [STEATOSIS_DESC[grade], q2]
        fs.append(finding("hepatic_steatosis", "liver", "liver", q2, part="liver",
                          method="ultrasound", grade=grade, site="liver"))
    else:
        lines += ["Normal hepatic echotexture. No focal hepatic lesion is seen.",
                  "Impression: Normal liver ultrasound."]
    return "ultrasound", "Abdominal ultrasound", lines, fs


def lab_panel(alt, ast, alp=None, bili=None, ldl=None):
    lines, fs = ["Test: Liver function panel" + (" and lipid profile." if ldl else ".")], []

    def lab(code, name, value, unit, ref, category="liver", organ="liver"):
        q = f"{name} {value} {unit} (reference {ref} {unit})."
        lines.append(q)
        fs.append(finding(code, category, organ, q, part=organ, method="lab_panel",
                          meas=(name, value, unit, f"{ref} {unit}")))
    lab("alt_level", "ALT", alt, "U/L", "7-56")
    lab("ast_level", "AST", ast, "U/L", "10-40")
    if alp is not None:
        lab("alp_level", "ALP", alp, "U/L", "44-147")
    if bili is not None:
        lab("bilirubin_total", "Total bilirubin", bili, "mg/dL", "0.1-1.2")
    if ldl is not None:
        lab("ldl_level", "LDL cholesterol", ldl, "mg/dL", "0-99", category="heart", organ="heart")
    title = "Liver function panel" + (" + lipids" if ldl else "")
    return "lab_panel", title, lines, fs


def echo(ef):
    q = f"Left ventricular ejection fraction is estimated at {ef}% by biplane Simpson method."
    lines = ["Examination: Transthoracic echocardiogram.", "Findings: " + q,
             "No pericardial effusion.", f"Impression: LVEF {ef}%."]
    return "echocardiogram", "Echocardiogram", lines, [
        finding("lvef", "heart", "heart", q, part="HRT_LV", method="echocardiogram",
                meas=("LVEF", ef, "%", None))]


def angiography(vessel, pct):
    if vessel == "LAD":
        q = f"{pct}% stenosis of the proximal left anterior descending (LAD) artery."
        site, part, name = "proximal LAD", "COR_LAD", "LAD stenosis"
    else:
        q = f"{pct}% stenosis of the mid right coronary artery (RCA)."
        site, part, name = "mid RCA", "COR_RCA", "RCA stenosis"
    lines = ["Procedure: Coronary angiography.", "Findings: " + q,
             "Other coronary arteries without significant narrowing."]
    return "angiography", "Coronary angiography", lines, [
        finding("coronary_stenosis", "heart", "heart", q, part=part, method="angiography",
                site=site, meas=(name, pct, "%", None))]


def ecg_nonspecific():
    q = "Non-specific ST-T changes."
    return "other", "12-lead ECG", ["Test: 12-lead ECG.", "Interpretation: Sinus rhythm. " + q], [
        finding("nonspecific_st_t_changes", "heart", "heart", q, part="heart", method="ecg")]


def ct_nodule(mm):
    q = f"A {mm} mm nodule in the right upper lobe is suspicious for malignancy."
    lines = ["Examination: CT chest with contrast.", "Findings: " + q,
             "Tissue sampling is recommended.", "Impression: Right upper lobe nodule, suspicious, not confirmed."]
    return "ct", "CT chest", lines, [
        finding("cancer_suspected", "cancer", "lung", q, status="suspected", part="right_lung",
                method="ct", laterality="right", site="right upper lobe")]


def ct_resolved():
    q = "The previously noted right upper lobe nodule has resolved."
    lines = ["Examination: CT chest.", "Findings: " + q, "Impression: No suspicious pulmonary nodule."]
    return "ct", "CT chest (follow-up)", lines, [
        finding("unknown", "unsupported", None, q, status="reported", method="ct")]


def path_lung():
    q = "Adenocarcinoma of the right upper lobe of the lung, pathologic Stage IB."
    lines = ["Specimen: Right upper lobe wedge resection.", "Diagnosis: " + q,
             "No metastatic sites are described in this report."]
    return "pathology", "Lung pathology", lines, [
        finding("cancer_primary_site", "cancer", "lung", q, status="confirmed", part="right_lung",
                method="pathology", laterality="right", site="right upper lobe", stage="IB")]


def path_breast():
    q = ("Invasive ductal carcinoma of the left breast, upper outer quadrant, "
         "histologic grade 2, pathologic Stage IIA.")
    lines = ["Specimen: Left breast core biopsy.", "Diagnosis: " + q,
             "No metastatic sites are described in this report."]
    return "pathology", "Breast pathology", lines, [
        finding("cancer_primary_site", "cancer", "breast", q, status="confirmed", part="left_breast",
                method="pathology", laterality="left", site="upper outer quadrant", grade="2", stage="IIA")]


def dermatology():
    q = "Seborrheic keratosis of the left forearm."
    return "other", "Dermatology note", ["Clinic: Dermatology.", "Assessment: " + q + " Benign appearance."], [
        finding("unknown", "unsupported", None, q)]


# ---------- cluster plans ----------

def clamp(v, lo, hi):
    return max(lo, min(hi, v))


def plan(cluster, n, rng, sex):
    """Return n builder results in chronological order."""
    out = []
    grade_state = None
    for i in range(n):
        p = i / max(1, n - 1)  # 0..1 progress

        def lv(base, slope=0, sd=6):
            return int(clamp(rng.gauss(base + slope * p, sd), 8, 220))

        if cluster == "healthy":
            k = i % 3
            if k == 0:
                out.append(lab_panel(lv(24), lv(22), rng.randint(50, 110), round(rng.uniform(0.3, 1.0), 1), rng.randint(70, 125)))
            elif k == 1:
                out.append(ultrasound(rng.uniform(13.0, 15.5)))
            else:
                out.append(echo(rng.randint(58, 67)))
        elif cluster.startswith("fatty_liver"):
            if cluster == "fatty_liver_increasing":
                grade = "I" if p < 0.45 else ("II" if p < 0.85 else "III")
                a, drift = lv(45, 45), 1.2 * p
            elif cluster == "fatty_liver_decreasing":
                grade = "II" if p < 0.4 else ("I" if p < 0.8 else None)
                a, drift = lv(85, -45), -0.6 * p
            else:
                grade = grade_state or rng.choice(["I", "II"])
                a, drift = lv(58, 0, 8), 0
            grade_state = grade
            if i % 2 == 0:
                out.append(ultrasound(15.0 + drift + rng.uniform(-0.3, 0.3), grade))
            else:
                out.append(lab_panel(a, int(a * rng.uniform(0.65, 0.85)), rng.randint(60, 140), round(rng.uniform(0.4, 1.3), 1), rng.randint(95, 160)))
        elif cluster == "enzymes_only":
            if i % 4 == 3:
                out.append(ultrasound(rng.uniform(13.5, 15.5)))
            else:
                a = lv(85, 0, 15)
                out.append(lab_panel(a, int(a * rng.uniform(0.6, 0.9)), rng.randint(80, 190), round(rng.uniform(0.6, 1.8), 1)))
        elif cluster in ("ef_reduced_stable", "ef_changing"):
            if i % 2 == 0:
                if cluster == "ef_reduced_stable":
                    ef = int(clamp(rng.gauss(38, 2.5), 28, 45))
                else:
                    ef = int(clamp(33 + 20 * p + rng.gauss(0, 2), 25, 60))
                out.append(echo(ef))
            elif i % 5 == 3:
                out.append(ecg_nonspecific())
            else:
                out.append(lab_panel(lv(28), lv(26), ldl=rng.randint(100, 170)))
        elif cluster == "cad":
            if i == n // 2:
                out.append(angiography("LAD" if rng.random() < 0.75 else "RCA", rng.choice([50, 60, 70, 75, 80, 85])))
            elif i % 3 == 0:
                out.append(echo(rng.randint(48, 60)))
            else:
                out.append(lab_panel(lv(30), lv(28), ldl=int(clamp(rng.gauss(165 - 60 * p, 12), 70, 220))))
        elif cluster == "mixed_liver_heart":
            k = i % 4
            if k == 0:
                out.append(ultrasound(rng.uniform(14.8, 16.2), "I" if p < 0.6 else "II"))
            elif k == 1:
                out.append(echo(int(clamp(rng.gauss(44 + 6 * p, 3), 30, 60))))
            elif k == 2:
                a = lv(60, 20)
                out.append(lab_panel(a, int(a * 0.75), ldl=rng.randint(110, 175)))
            else:
                out.append(ecg_nonspecific() if rng.random() < 0.5 else lab_panel(lv(55), lv(42)))
        elif cluster == "oncology_localized":
            if i == 1:
                out.append(path_breast() if sex == "F" and rng.random() < 0.5 else ct_nodule(rng.randint(8, 18)))
            elif i == 2 and out[1][0] == "ct":
                out.append(path_lung())
            elif i % 2 == 0:
                out.append(lab_panel(lv(26), lv(24), rng.randint(50, 120), round(rng.uniform(0.3, 1.0), 1)))
            else:
                out.append(ultrasound(rng.uniform(13.2, 15.2)))
        elif cluster == "suspected_resolved":
            if i == 1:
                out.append(ct_nodule(rng.randint(5, 9)))
            elif i == 3:
                out.append(ct_resolved())
            else:
                out.append(lab_panel(lv(27), lv(25), ldl=rng.randint(80, 130)))
        else:  # noisy
            out.append(dermatology() if i % 3 == 1 else lab_panel(lv(32), lv(30)))
    return out


HEROES = [
    # (id, name, sex, birth, height, weight, blood, cluster, [(date, report)], held_count)
    ("GEN-0001", "Ava Sterling", "F", date(1986, 3, 14), 166, 74, "A+", "fatty_liver_increasing", [
        ("2023-02-10", lab_panel(48, 36, 88, 0.7, 118)),
        ("2023-05-22", ultrasound(15.0, "I")),
        ("2023-11-06", lab_panel(61, 44, 95, 0.8)),
        ("2024-06-18", ultrasound(15.4, "I")),
        ("2025-01-27", lab_panel(72, 51, 102, 0.9, 128)),
        ("2025-07-14", ultrasound(15.9, "II")),
        ("2026-01-20", lab_panel(79, 57, 108, 0.9)),
        ("2026-06-09", ultrasound(16.4, "III")),
    ], 2),
    ("GEN-0002", "Rohan Iyer", "M", date(1971, 9, 2), 178, 88, "B+", "cad", [
        ("2022-09-12", lab_panel(31, 27, ldl=168)),
        ("2023-01-16", echo(41)),
        ("2023-04-03", ecg_nonspecific()),
        ("2023-08-21", angiography("LAD", 70)),
        ("2024-03-11", echo(46)),
        ("2024-11-04", lab_panel(29, 25, ldl=112)),
        ("2025-09-15", echo(52)),
        ("2026-05-18", lab_panel(27, 24, ldl=96)),
    ], 2),
    ("GEN-0003", "Lena Ortiz", "F", date(1979, 12, 5), 162, 63, "O+", "mixed_liver_heart", [
        ("2023-03-08", ultrasound(14.8, "I")),
        ("2023-10-02", lab_panel(52, 39, 90, 0.6, 121)),
        ("2024-02-19", ct_nodule(8)),
        ("2024-06-10", echo(57)),
        ("2024-09-23", ct_resolved()),
        ("2025-02-17", path_breast()),
    ], 2),
]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="datasets/generated")
    ap.add_argument("--demo-pack", default="fixtures/reports/demo_pack")
    ap.add_argument("--seed", type=int, default=42)
    args = ap.parse_args()
    rng = random.Random(args.seed)
    os.makedirs(args.out, exist_ok=True)
    os.makedirs(args.demo_pack, exist_ok=True)

    patients, reports, findings = [], [], []
    hero_reports = sum(len(h[8]) for h in HEROES)
    others = TOTAL_PATIENTS - len(HEROES)
    counts = [rng.randint(6, 14) for _ in range(others)]
    diff = TOTAL_REPORTS - hero_reports - sum(counts)
    while diff != 0:
        j = rng.randrange(others)
        if diff > 0 and counts[j] < 14:
            counts[j] += 1
            diff -= 1
        elif diff < 0 and counts[j] > 6:
            counts[j] -= 1
            diff += 1

    names = set()
    rid = 0

    def add_report(pid, d, built, held=False, date_missing=False):
        nonlocal rid
        rid += 1
        rtype, title, lines, fs = built
        report_id = f"R{rid:05d}"
        date_line = [] if date_missing else [f"Report date: {d.isoformat()}."]
        text = "\n".join([HEADER] + lines[:1] + date_line + lines[1:])
        reports.append({"report_id": report_id, "patient_id": pid,
                        "report_date": "" if date_missing else d.isoformat(),
                        "report_date_status": "missing" if date_missing else "reported",
                        "report_type": rtype, "title": title, "text": text,
                        "held_for_demo": 1 if held else 0})
        for k, f in enumerate(fs, 1):
            assert f["evidence"]["quote"] in text, f["evidence"]["quote"]
            m = f.get("measurement") or {}
            findings.append({"finding_id": f"{report_id}-f{k}", "report_id": report_id, "finding_key": f"f{k}",
                             "category": f["category"], "organ": f["organ"] or "", "part": f["part"] or "",
                             "finding_code": f["finding_code"], "diagnostic_status": f["diagnostic_status"],
                             "laterality": f["laterality"] or "", "site_description": f["site_description"] or "",
                             "reported_grade": f["reported_grade"] or "", "reported_stage": f["reported_stage"] or "",
                             "measurement_name": m.get("name") or "",
                             "value": "" if m.get("value") is None else m["value"],
                             "unit": m.get("unit") or "", "reference_range": m.get("reference_range") or "",
                             "method": f["method"] or "", "evidence_quote": f["evidence"]["quote"], "evidence_page": 1})
        return report_id, title, rtype, text, fs

    for (pid, name, sex, birth, h, w, blood, cluster, seq, held_n) in HEROES:
        names.add(name)
        patients.append({"patient_id": pid, "display_name": name, "sex": sex, "birth_date": birth.isoformat(),
                         "height_cm": h, "weight_kg": w, "blood_group": blood, "cluster": cluster, "is_hero": 1})
        for idx, (ds, built) in enumerate(seq):
            held = idx >= len(seq) - held_n
            report_id, title, rtype, text, fs = add_report(pid, date.fromisoformat(ds), built, held=held)
            if held:
                fx = {"fixtureKey": f"demo_{report_id.lower()}", "assignedSyntheaPatientId": pid,
                      "assignmentNote": "Generated synthetic demo report held back for live 'Add report' in the demo.",
                      "title": f"{title} (synthetic demo)", "reportType": rtype, "reportDate": ds, "text": text,
                      "extraction": {"schema_version": "1.0", "report_type": rtype, "report_date": ds,
                                     "findings": [dict(f, finding_id=f"f{k}") for k, f in enumerate(fs, 1)]}}
                with open(os.path.join(args.demo_pack, fx["fixtureKey"] + ".json"), "w") as fh:
                    json.dump(fx, fh, indent=2)

    weights = [w for _, w in CLUSTERS]
    for i, n in enumerate(counts):
        pid = f"GEN-{i + len(HEROES) + 1:04d}"
        sex = rng.choice(["F", "M"])
        for _ in range(50):
            name = f"{rng.choice(FIRST_F if sex == 'F' else FIRST_M)} {rng.choice(LAST)}"
            if name not in names:
                break
        names.add(name)
        cluster = rng.choices([c for c, _ in CLUSTERS], weights)[0]
        birth = date(rng.randint(1945, 2000), rng.randint(1, 12), rng.randint(1, 28))
        h = rng.randint(152, 192) if sex == "M" else rng.randint(148, 180)
        bmi = rng.uniform(26, 38) if cluster.startswith(("fatty", "mixed")) else rng.uniform(19, 34)
        patients.append({"patient_id": pid, "display_name": name, "sex": sex, "birth_date": birth.isoformat(),
                         "height_cm": h, "weight_kg": round(bmi * (h / 100) ** 2), "blood_group": rng.choice(BLOOD),
                         "cluster": cluster, "is_hero": 0})
        d = date(rng.randint(2019, 2023), rng.randint(1, 12), rng.randint(1, 28))
        steps = [rng.randint(45, 210) for _ in range(n)]
        span = (LAST_DATE - d).days
        if sum(steps) > span:
            steps = [max(14, int(s * span / sum(steps))) for s in steps]
        missing_at = rng.randrange(n) if cluster == "noisy" else -1
        for k, built in enumerate(plan(cluster, n, rng, sex)):
            add_report(pid, min(d, LAST_DATE), built, date_missing=(k == missing_at))
            d += timedelta(days=steps[k])

    assert len(reports) == TOTAL_REPORTS, len(reports)
    assert len(patients) == TOTAL_PATIENTS
    for fname, rows in (("patients.csv", patients), ("reports.csv", reports), ("findings.csv", findings)):
        with open(os.path.join(args.out, fname), "w", newline="") as fh:
            wr = csv.DictWriter(fh, fieldnames=list(rows[0].keys()))
            wr.writeheader()
            wr.writerows(rows)
    print(f"patients={len(patients)} reports={len(reports)} findings={len(findings)} "
          f"held_for_demo={sum(r['held_for_demo'] for r in reports)}")


if __name__ == "__main__":
    main()
