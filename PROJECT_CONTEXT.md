# MediVerse 3D — project context (read this first, skip scanning)

Last updated: 2026-11-22. Keep this file short; update it when architecture or status changes.

## What it is
Patient-facing educational app: user adds a medical report → findings extracted (with quotes) → user reviews → findings drive **illustrative** changes on a 3D body / detailed heart / detailed liver → all reports kept as history (past vs current shown differently) → AI assistant explains reports with citations. Hackathon demo, synthetic data only. Not a diagnostic tool.

Source docs: `mediverse_3d_complete_prd.md` (PRD, do not edit), `TECH_STACK.md`, `docs/IMPLEMENTATION_PLAN.md` (v2 plan, status in its header), `README.md` (run + verification), `contracts/README.md` (3D bridge).

## Stack
Flutter 3.50 Web + Riverpod 3 + fl_chart · Serverpod 4.1.2 (embedded Postgres, port 8090) · Three.js 0.170 viewer in one persistent iframe (`backend/mediverse_flutter/web/anatomy/`) · 3DBlend body GLB (`viewer/3DBlend`, upstream clone, untouched) · Blender 5.3 for detailed organs (`tool/blender/build_organs.py` → `web/anatomy/organs/`) · Gemini adapter (server-only, untested, no key) · Python stdlib for data tools.

## Layout
- `backend/mediverse_server/lib/src/` — `models/*.spy.yaml`, `domain/` (vocabulary, finding_validator, scene_mapper, report_comparator = safety rules), `services/` (dataset_seeder, body_state_service, fixtures, storage, extraction, explainer, demo_auth, report_service; synthea_seeder dormant), `endpoints/` (patient, report, scene, history, guidance, body, profile). `generated/` = never edit.
- `backend/mediverse_client/` — generated, never edit.
- `backend/mediverse_flutter/lib/` — `ui/` (v2: shell, body_tab, organ_charts, records_tab, report_sheet, add_report, assistant_tab, profile_sheet, state = providers + viewer payload, theme, anatomy_host*), `app/identity.dart`, `features/auth` (demo entry), `features/reports/upload_flow.dart`. Viewer: `web/anatomy/{index.html,viewer.js}`; body assets copied by `tool/sync_anatomy_assets.sh`; Blender-baked organs in `web/anatomy/organs/`.
- `contracts/` — scene.v1 schema + v2 bridge notes (README). `fixtures/reports/` (demo + `eval/`, JSON + PDF). `datasets/generated/` (generate.py, 1,000 patients / 10,000 reports; seeded by `dataset_seeder.dart`). `datasets/synthea/` dormant.

## Run
`cd backend/mediverse_server && serverpod runner start` (API 8180, Insights 8181) · app: `flutter build web --release` then serve `build/web` on 8182 (`.claude/launch.json` → `mediverse-web`), or `flutter run -d web-server --web-port 8182 --web-hostname localhost` · tests: `dart test` (server, 51 pass), `flutter test` (3 pass) · organs: `Blender -b --factory-startup -P tool/blender/build_organs.py`. Never use port 8081.

## Non-negotiable rules
- Scenes come only from server `SceneMapper` + allowlisted scene IDs; AI output never drives 3D directly.
- Only user-confirmed findings with an evidence quote change the 3D view.
- No fat grade from ALT/AST, no stenosis from EF, no cancer markers from stage, "suspicious" ≠ cancer.
- Comparisons use neutral words (increased/decreased/different/not comparable); no better/worse, no health scores.
- Organ looks: lab values never change an organ; steatosis texture only from imaging, extent = reported grade (I/II/III preset), labelled "not a fat measurement"; geometry never changes with a finding; colour = when reported, not severity.
- Every 3D view labeled "Illustrative anatomy — not a patient-specific reconstruction".
- API keys server-side only. Synthetic data only. Demo identities (`demo-user`, `demo-guest`) are not real auth.

## Status (v2 built, 2026-11-22)
v1 (F1 upload+review, F2 scenes, F3 history, F4 template explainer, demo auth, eval set) plus v2: generated 10k-report dataset + seeder, BodyState layers / organ trends / profile / demo library endpoints, persistent viewer with Body/Heart/Liver modes, layers, timeline, filters, liver compare, Blender-refined liver (neutral, steatosis I/II/III, nodular) and heart (myocardium + epicardial fat, LAD/RCA/LCX masks, pumping morph kept), 3-tab UI (Body · Records · Assistant) + profile + add-report flow. Verified in browser at 1024×768. Deployed 2026-11-22 to Serverpod Cloud project `mediverse`: app https://mediverse.serverpod.space/, API https://mediverse.api.serverpod.space/ (redeploy: `cd backend/mediverse_server && serverpod cloud deploy`). Not done: Gemini live test, real auth, Assistant v2 with an LLM (P5).

P7/P8 (2026-11-22): `report.resetDemoLibrary(patientId)` + Profile "Reset demo reports" button (removes only demo-library reports; owner-checked; tested). Body model compressed with gltfpack 1.3.0 (`-cc -kn -km -ke`, 15 MB → 3 MB, all named nodes/morphs/extras kept) as `web/anatomy/assets/astronaut_digital_twin.meshopt.glb`; viewer uses MeshoptDecoder, falls back to the original GLB, shows % load progress. three.js 0.170 vendored in `web/anatomy/vendor/three/` (MIT, no CDN). Regenerate: `GLTFPACK="npx --yes gltfpack@1.3.0" ./tool/sync_anatomy_assets.sh`.
P11 step 1 + P14 (2026-12-19): assistant voice (`lib/ui/voice*.dart`, Web Speech API, `answerToSpeech` in `assistant_tab.dart`), phone layout at 375 px (icon-only mode switch, stacked assistant header, sideways organ cards), widget test at phone width, GitHub Actions CI. Tests: server unit 41, app 8.
Gotcha: server `.gitignore` has `build/`, so Serverpod Cloud drops any `build/` folder inside `web/app` (the site then serves index.html with 200 → "MIME text/html" module errors). Never put shipped web files in a folder named `build`. gltfpack moves meshes into unnamed child nodes: resolve meshes with `meshesUnder(node(...))`, not `node(...).material`.

Gotchas: Flutter sheets over the iframe can't get clicks inside its rect → `AnatomyHost` sets iframe `pointer-events:none` while another route is on top. The in-app browser pane may run the page hidden (rAF throttled) → screenshots lag one frame.
