# MediVerse 3D — Tech Stack and Implementation Contract

## Product goal
A medical-report education app: upload a synthetic or consented PDF/image report → extract evidence-linked findings → validate and confirm → select a predefined educational 3D organ scene → store report history → compare documented findings and historical scene states. Do not present educational models as patient-specific reconstructions or diagnoses.

## Required stack
| Layer | Technology | Responsibility |
|---|---|---|
| App | Flutter (Dart) + Riverpod | Main patient dashboard, report upload, history and comparison UI |
| Backend | Serverpod 4 (Dart) | Typed endpoints, uploads, extraction orchestration, ownership, validation |
| Database | PostgreSQL via Serverpod | Patient, report, finding, and visualization state records |
| Extraction | Gemini API (server-side only) | PDF/image report to evidence-linked structured findings |
| 3D | Existing 3DBlend full-body web application + separately developed liver/heart viewer | Anatomy selection, educational overlays and scene changes |
| Bridge | Web viewer embedded in Flutter Web (iframe/platform web view as appropriate), versioned JSON contract and secure message bridge | Avoid rewriting working 3D code |
| Data | Attached Synthea 100-patient CSV sample (~7 MB archive) | Fictional profiles, observations, conditions, encounter history; not diagnostic reports or 3D geometry |
| Tests | Dart tests + synthetic fixture PDFs/JSON | Extraction validation, mapping and longitudinal comparisons |

## Existing repo
- Clone `https://github.com/pkapil-star/3DBlend` into `third_party/3DBlend` or `viewer/3DBlend` **only if it does not overwrite the user's existing full-body build**.
- Inspect actual repo README, manifests, entrypoints, license and 3D rendering implementation before choosing commands or adding packages. The repo's actual stack has **not been independently verified** here.
- Preserve original files, document upstream origin and any modifications. Do not assume React, Three.js or a particular package manager without checking.
- Another agent is already building detailed liver and heart organs. Do not duplicate that work; implement a mock viewer adapter first.

## Monorepo layout (adapt to existing files)
```
mediverse/
  TECH_STACK.md
  docs/PRD.md                 # user-supplied PRD, do not rewrite
  viewer/3DBlend/            # existing body viewer, cloned only if needed
  app/                       # Flutter client
  backend/                   # Serverpod 4 project (server, client, shared generated code)
  datasets/synthea/          # selected CSVs; exclude from git unless intentionally public
  fixtures/reports/          # synthetic PDFs and ground-truth JSON
  contracts/scene.v1.json
```

## Data models
- Patient: internal ID, optional synthetic Synthea patient ID, display metadata, owner ID.
- MedicalReport: patient ID, report date, upload path, mime, processing status, source, extraction version.
- MedicalFinding: report ID, organ, finding code, typed value, unit, certainty, quoted source text, page if available, review status.
- VisualizationState: report ID, scene ID, schema version, parameters JSON, evidence finding IDs, illustrative flag.
- For history, compare only compatible finding codes, units, test methods and dates. No unsupported clinical inference.

## Scene contract v1
```json
{
  "version": "1.0",
  "patientId": "demo-001",
  "reportId": "report-002",
  "organ": "liver",
  "sceneId": "LIVER_STEATOSIS_EDUCATIONAL",
  "parameters": {"reportedGrade": "II"},
  "evidenceFindingIds": ["finding-001"],
  "illustrative": true
}
```
Supported scene IDs: `BODY_OVERVIEW`, `LIVER_NEUTRAL`, `LIVER_STEATOSIS_EDUCATIONAL`, `LIVER_NODULAR_EDUCATIONAL`, `HEART_NEUTRAL`, `HEART_EF_EDUCATIONAL`, `HEART_LAD_STENOSIS_EDUCATIONAL`, `CANCER_PRIMARY_SITE_MARKER`, `UNSUPPORTED_TEXT_ONLY`. Coordinate with the organ-building agent on actual parameters and names before integration.

## Synthea import
Import a small subset of `patients.csv`, `observations.csv`, `conditions.csv`, optionally `encounters.csv`, joined by patient IDs. Preserve original observation date, code/description, numeric value, unit, and source. Prefer selecting a patient with repeated relevant observations. Do not claim CSV observations are ultrasound/pathology reports. Do not invent links between separate synthetic PDFs and Synthea patients; explicitly assign reports to a chosen fictional patient.

## Medical safety and privacy
- Do not infer fatty liver grade from ALT/AST alone, stenosis from EF alone, or metastasis from cancer stage alone.
- Never invent lesion coordinates, severity, diagnostic certainty, or improvement/worsening unsupported by comparable reports.
- Require evidence quote and review before activating disease-specific overlays.
- Label 3D scenes educational, not patient-specific reconstructions.
- Keep Gemini credentials on the backend, validate MIME and upload size, and prevent cross-patient access.
- Use synthetic data for the demo; don't commit personal medical data or API keys.

## Immediate coding milestone
1. Clone or identify the existing 3DBlend viewer safely; verify it runs without modifying its core.
2. Scaffold Serverpod 4 and Flutter according to the locally installed versions; avoid port conflicts (especially 8081).
3. Create a working `GET patient history` endpoint from **one or two** imported synthetic patients.
4. Display a Flutter patient profile and dated observations, using real imported CSV rows.
5. Implement mock report → reviewed finding → scene JSON → mock viewer panel; later replace mock with Gemini and actual 3D viewer.
6. Add one test for report comparison and one for refusing unsupported liver-grade inference.

## Definition of done for first iteration
A single command sequence starts the backend and app; user can select a fictional patient, see authentic dated CSV observations, and trigger a demo report whose validated JSON produces a scene contract. Existing 3D full-body app still runs independently. Include exact commands, any errors, and next task in README.

---

## Implementation notes (added 2026-11-22, first slice)

Verified versions: Flutter 3.50.1, Dart 3.14.0, Serverpod CLI/packages 4.1.2, flutter_riverpod 3.5.0, file_picker 13.4.1.

- **Layout as built:** `backend/` is the standard Serverpod workspace (`mediverse_server`, generated `mediverse_client`, `mediverse_flutter`). The Flutter app lives at `backend/mediverse_flutter` instead of `app/` so generated client linkage stays standard.
- **Database:** Serverpod 4 embedded PostgreSQL (`config/development.yaml` → `dataPath`, port 8090). Docker not required. Tests use a separate embedded test DB.
- **Ports:** API 8180, Insights 8181 (moved off 8080/8081), Flutter web 8182.
- **3DBlend (actual stack):** Blender asset pipeline + standalone three.js GLB viewer (`viewer/index.html`, three 0.170 via CDN, loads `export/astronaut_digital_twin.glb` + `manifests/*.json`) + a separate Vite/React 19/TypeScript app (`crew-health-check-app`, three 0.187). No LICENSE file in the repo. Cloned untouched into `viewer/3DBlend` at commit `07edad4`.
- **Models:** `Patient`, `ClinicalObservation`, `PatientCondition`, `MedicalReport`, `MedicalFinding`, `VisualizationState` (+ DTOs `SceneContract`, `PatientHistory`, `ReportDetail`, `ReportComparison`, `ComparisonItem`, `FindingReview`, `UploadTarget`, exception `MediverseException`).
- **Scene contract:** `contracts/scene.v1.json` adds optional `labels`, `warnings`, `disclaimer`, `reportDate`, `reportDateStatus` to the v1 example above; ID formats are `patient-<n>`, `report-<n>`, `finding-<n>`.
- **Extraction:** `ExtractionAdapter` interface; `MockExtractionAdapter` (bundled fixtures only) is the default; `GeminiExtractionAdapter` (REST, strict `responseSchema`) activates when `GEMINI_API_KEY` is set server-side. Not exercised without a key.
- **Auth:** not wired in this slice; owner scoping uses `demo-user` (see README deviations).
- Full run commands, demo checklist and limitations: `README.md`. 3D integration: `contracts/README.md`.
