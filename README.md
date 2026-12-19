# MediVerse 3D

Educational medical-report companion: a synthetic report → evidence-linked findings → **user review** → server-decided, allowlisted 3D scene → **one persistent 3D body / detailed heart / detailed liver** where every reviewed report is a layer (current in teal, past in slate) → organ trend charts → **grounded, cited assistant**.

> Synthetic data only. Every 3D state is an **illustrative** educational scene, never a patient-specific reconstruction or diagnosis. Demo identities are not real sign-in.

Product requirements: [`mediverse_3d_complete_prd.md`](mediverse_3d_complete_prd.md) (unchanged). Stack: [`TECH_STACK.md`](TECH_STACK.md). v2 plan + status: [`docs/IMPLEMENTATION_PLAN.md`](docs/IMPLEMENTATION_PLAN.md). 3D bridge: [`contracts/README.md`](contracts/README.md).

## Live deployment (Serverpod Cloud)

- App: https://mediverse.serverpod.space/ (Flutter web, served by the Serverpod web server)
- API: https://mediverse.api.serverpod.space/ · Insights: https://mediverse.insights.serverpod.space/
- Project `mediverse` (managed Postgres). First boot applied migrations and imported the dataset (1,000 patients, 9,994 reports, 25,435 findings). Demo identities only — anyone with the link can browse the synthetic data; never upload real reports.

Redeploy after changes (pre-deploy runs `serverpod generate`, `bundle_assets`, `flutter_build` from `scloud.yaml`):

```bash
cd backend/mediverse_server && serverpod cloud deploy
```

Status and logs: `scloud status live`, `scloud log --since 10m` (from `backend/mediverse_server`).

## What's in the v2 build

| Area | Status |
|---|---|
| App shell | Body · Records · Assistant tabs, profile dialog (patient switch, height/weight/BMI, blood group, conditions), **Add report** in the app bar. |
| Body tab | Persistent Three.js viewer (one iframe, kept alive across tabs) with Body / Heart / Liver modes, left filter rail (current/past layers, labels, see-through skin, body systems, liver *compare*), timeline (all reports or up to a date), organ cards with reported-value sparklines and full chart sheets (reference band shaded, no scores). |
| Detailed organs | Refined in **Blender** (`backend/mediverse_flutter/tool/blender/build_organs.py`) and baked to textures: liver (falciform groove, gallbladder) with illustrative states *neutral*, *steatosis* (extent follows the **reported** grade I / II / III — a descriptor, never a fat %) and *nodular*; heart chambers with myocardium + epicardial fat, coronary arteries carrying LAD / RCA / LCX masks, great vessels trimmed to short stumps in Heart mode (specimen-style view), and a reported LAD narrowing highlights the LAD plus an illustrative plaque collar at the proximal-mid LAD; conceptual `Heart_Contract` pumping kept (the plaque moves with it). Shape never changes with a finding. |
| Findings on the 3D | Dots on the reported organ part (teal = current report, slate = past, fading with age, amber = suspected/uncertain); click a dot → the report sentence. Lab-only reports never change an organ's look. |
| Add report | Upload (consent → PDF/JPG/PNG → optional report date) or **demo report library** (pre-labelled demo extraction, no AI) → one review card → *Confirm* → camera flies to the organ. |
| Records | Month-grouped timeline, organ/status filters, search, report sheet with quotes, verification marks, per-finding review menu, delete. |
| Assistant | Chat about one reviewed report; four-part answers with citation chips; boundary messages for diagnosis/treatment/dosage; template explainer (no AI provider). **Voice:** mic button to ask by voice and a speaker button to read any answer aloud (browser Web Speech API, no key; hidden where the browser lacks it). |
| Data | Generated synthetic dataset: 1,000 patients, 10,000 reports (9,994 imported; the rest form the hero patients' demo library), ~25k findings with verifiable quotes. Hero patients: Ava Sterling (liver), Rohan Iyer (heart), Lena Ortiz (mixed). |
| Phone layout | At 375 px the mode switch is icon-only, the assistant's report picker moves under the title, and organ cards scroll sideways (covered by a widget test). |
| CI | GitHub Actions: server analyze + `dart test`, app analyze + `flutter test`, web release build. |
| Not done | Gemini live test and LLM-written answers (need a key), real sign-in (needs an email sender), streaming progress + shared view (P10). Deployed to Serverpod Cloud (see above). |

## Layout

```
MediVerse3D/
  mediverse_3d_complete_prd.md, TECH_STACK.md, PROJECT_CONTEXT.md, docs/IMPLEMENTATION_PLAN.md
  backend/                               # Serverpod 4.1.2 workspace
    mediverse_server/                    # endpoints, models, domain rules (scene mapper = safety), seeders, tests
    mediverse_client/                    # GENERATED — do not edit
    mediverse_flutter/                   # Flutter Web app
      lib/ui/                            # v2 UI: shell, body_tab, organ_charts, records_tab, report_sheet,
                                         #        add_report, assistant_tab, profile_sheet, state, theme, anatomy_host*
      web/anatomy/viewer.js, index.html  # persistent Three.js viewer
      web/anatomy/assets/                # 3DBlend body GLB (copied by tool/sync_anatomy_assets.sh, git-ignored)
      web/anatomy/organs/                # Blender-baked liver/heart GLBs + state textures (~8 MB)
      tool/blender/build_organs.py       # rebuilds web/anatomy/organs/ headless
      tool/blender/mediverse_organs_workfile.blend  # saved Blender work session (studio scenes, materials)
  contracts/                             # scene.v1 schema + v2 bridge notes
  datasets/generated/                    # generate.py (fixed seed) → patients/reports/findings CSV
  fixtures/reports/                      # demo + eval report fixtures (JSON + PDF)
```

## Run it

Prerequisites (verified): Flutter 3.50.1 / Dart 3.14, Serverpod CLI 4.1.2; Blender 4.2+ only to rebuild organs. Serverpod's embedded PostgreSQL runs on 8090 (no Docker). three.js 0.170 loads from jsDelivr, so the browser needs internet for 3D.

One-time, copy the 3DBlend body into the viewer:

```bash
cd backend/mediverse_flutter && ./tool/sync_anatomy_assets.sh
```

Backend (applies migrations, imports the generated dataset on first boot):

```bash
cd backend/mediverse_server && serverpod runner start
```

App (release build served statically — what was verified):

```bash
cd backend/mediverse_flutter && flutter build web --release && python3 -m http.server 8182 --bind localhost --directory build/web
```

Or with hot reload: `flutter run -d web-server --web-port 8182 --web-hostname localhost`. Open http://localhost:8182. Ports: 8180 API, 8181 Insights, 8090 Postgres, 8182 app. Never use 8081.

Rebuild the detailed organs (optional, a few minutes; writes `web/anatomy/organs/`):

```bash
cd backend/mediverse_flutter && /Applications/Blender.app/Contents/MacOS/Blender -b --factory-startup -P tool/blender/build_organs.py
```

Tests:

```bash
cd backend/mediverse_server && dart test
```

The integration tests start an embedded Postgres, which needs a `database` password for the `test` run mode. `config/passwords.yaml` is gitignored, so either keep a local one with a `test: database:` entry or set `SERVERPOD_PASSWORD_database` (any value works for the embedded database). Without it Serverpod exits before the tests start and prints nothing.

```bash
cd backend/mediverse_flutter && flutter test
```

## Three-minute demo path

1. http://localhost:8182 → **demo-user** → Ava Sterling opens on **Body**: see-through body with heart and liver inside, past reports as faint layers.
2. **Liver** mode → detailed liver. Timeline *Feb '23* (lab panel) → healthy glossy liver, "no structural liver change is depicted". *All reports* → diffuse fatty texture (latest ultrasound, grade III). Turn on **Compare earliest vs latest** → grade I (patchy) and grade III (diffuse) livers side by side.
3. **Add report** → *Demo report library* → *Abdominal ultrasound (synthetic demo)* → review card with verified quotes → **Confirm** → camera flies to the liver, new teal layer, Liver card gains the point.
4. Profile → **Rohan Iyer** → **Heart** mode → specimen-style heart (epicardial fat, aortic arch, trimmed great vessels), LAD highlighted with an illustrative plaque and the conceptual cross-section, conceptual pumping with the reported LVEF; Heart card shows the LVEF trend.
5. **Records** → filter Heart / Liver, open a report, see the source sentence and verification mark.
6. **Assistant** → *What changed since my previous report?* → cited four-part answer; *What medicine should I take?* → boundary message.
7. Profile → *Switch account* → **demo-guest** → no patients (ownership).

## Backend API (Serverpod typed endpoints; all `requireLogin`, owner-scoped)

| Endpoint | Methods |
|---|---|
| `patient` | `listPatients`, `getPatientHistory` |
| `body` | `getBodyState(patientId)` (all reviewed reports as layers), `getOrganTrends(patientId)` |
| `report` | `listDemoLibrary`, `addDemoReport`, `loadDemoReports`, `listReports`, `getReport`, `createUploadTarget`, `finalizeUpload`, `analyzeReport`, `reviewFindings`, `deleteReport` |
| `profile` | `getProfile`, `updateProfile` |
| `scene` | `getSceneConfig` (v1 single-report scene) |
| `history` | `getTimeline`, `compareReports` |
| `guidance` | `askAboutReport`, `getConversation` |

## Safety rules (implemented)

- Scenes come only from the server `SceneMapper` + allowlisted scene IDs; AI output never drives the 3D. Only confirmed/edited findings with a quote change the view.
- Lab values (ALT/AST, lipids) never change an organ's look; a steatosis texture needs an imaging report. The texture's extent echoes the radiologist's reported grade only and is labelled illustrative, "not a fat measurement". No darkening/"corrosion".
- EF never implies stenosis; the LAD highlight needs a reported LAD finding. Pumping is conceptual.
- Cancer: approved broad anchors only; "suspicious" never shows a cancer marker; stage never adds markers.
- Colour means *when* a report was made (current/past), never how bad something is. Comparisons use neutral words (increased / decreased / different / not comparable); charts show reported values with the report's reference band, no health scores.
- The viewer iframe receives no patient identifiers or quotes; postMessage is origin-checked both ways.
- Uploads: consent version, PDF/JPG/PNG ≤ 10 MB, magic bytes, private owner-scoped storage. No API keys in Flutter.

## Limitations

- Extraction for uploads is the mock adapter (bundled fixtures by key/SHA-256); the Gemini adapter is untested without a key. The demo library uses pre-labelled extraction and says so in the UI.
- Assistant is a deterministic template explainer, not an LLM.
- One generic 3DBlend body for every patient; detailed organs are refined from its liver/heart, not anatomical scans. LAD/RCA/LCX masks are derived from groove proximity (approximate, labelled illustrative).
- Demo identities only; replace with Serverpod auth before any real data.

## Verification (this build)

- Server `dart test` 51/51. Flutter `flutter analyze` (info-level `material.dart` deprecations only), `flutter test` 3/3 (viewer payload privacy + timeline roles, shell + add-report flow).
- Browser (1024×768): Body/Heart/Liver modes, timeline, compare, add-report → review → confirm → fly-to, Records, Assistant answer + refusal, profile switch, BMI.
