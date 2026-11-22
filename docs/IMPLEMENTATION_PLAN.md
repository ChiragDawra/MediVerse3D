# MediVerse 3D — v2 implementation plan (demo build)

**Status (2026-11-22): P1–P4 built and browser-verified; P3 detailed organs done in Blender (`tool/blender/build_organs.py`); P5 = template assistant in chat UI (no Gemini key); P6 partly (tests green, docs updated; no timed rehearsal yet).** Decisions taken: halo dots + illustrative textures (no corrosion); 10,000 reports / 1,000 patients; organs refined from the 3DBlend body in Blender; no Gemini key; Synthea hidden. Steatosis texture extent follows the *reported* grade (I/II/III presets, labelled not a fat measurement).
Builds on v1 (see `PROJECT_CONTEXT.md`). Open decisions are in §9; defaults are marked *(default)*.

---

## 0. Goal and the 3-minute judge story

One screen tells the story: a body you can rotate, a detailed heart/liver, and every report the user ever added drawn on it — **past in muted blue, current in teal** — with the source sentence one tap away.

Demo script (target):
1. Open app → **Body** tab: hero patient already has 3 past reports; faint past markers visible.
2. Tap **+** → *Demo report library* → "Ultrasound — Mar 2026" → 2-second processing → one review card → **Confirm**.
3. Camera flies to the liver, switches to the **detailed liver**; new finding animates in (teal); previous ones stay (blue). Organ chart below gains a point.
4. Toggle **Heart** → EF trend and conceptual pumping; add an echo report live.
5. **Records** tab → timeline of all reports, filter by organ, open source quote.
6. **Assistant** tab → "What changed since my last scan?" → cited answer; "What medicine should I take?" → polite boundary.

---

## 1. Decisions that change the original ask (and why)

| Your idea | Plan | Why |
|---|---|---|
| "Dark corrosion" around a degrading organ | **Finding halo**: clusters of small glowing dots on the reported region + an illustrative surface texture only for imaging-reported findings (e.g. pale mottling for steatosis). Colour = **when** it was reported (past/current), not how "bad" it is. | PRD §6.1 forbids "corrosion"/darkening/damage visuals, especially from lab values. Judges in health tracks penalise alarming, implied-diagnosis visuals. Dots keep your "visible change" feel without claiming damage. |
| Graph of "health" of each organ | **Measurements over time** per organ: line charts of reported values (ALT, AST, EF, liver span, LDL…) with the lab's reference band shaded, plus a strip of reported descriptors (e.g. "Grade I → Grade II"). No score. | A health score is a diagnosis. PRD §15.2: neutral wording only. Charts still look rich. |
| Review step is slow | Keep the review gate but make it **one card + one Confirm button** (expand to see quotes). | PRD F1 is non-negotiable; it's also a strong safety point to show judges. |
| Synthea not relevant | Replace with a **generated synthetic dataset** (§4). Keep Synthea code dormant. | Data must match the app's report types. |
| Everything AI-driven | AI extracts and explains; **the server decides what is drawn** (allowlisted scenes). Without a Gemini key, demo PDFs use a clearly labelled *pre-labelled demo extraction*. | Safety + honesty in the demo. |

---

## 2. UX / UI system

### 2.1 Navigation
Bottom bar (3 tabs): **Body** · **Records** · **Assistant**. Every tab: top-right **profile avatar** → profile sheet. Bottom-right **+ FAB** on Body and Records.

### 2.2 Body tab (main)
```
┌──────────────────────────────────────────────────────────┐
│ MediVerse            [ Body | Heart | Liver ]       (◉)  │  ← segmented switch, profile
├────┬─────────────────────────────────────────────────────┤
│ ▣  │                                                     │
│ ▣  │              3D VIEW (persistent)                   │
│ ▣  │   body / detailed heart / detailed liver            │
│ ▣  │   teal = current report · blue = past reports       │
│ ▣  │                                                     │
│ ⏱  │   [legend]  [timeline scrubber: All ◀──●──▶ dates]  │
├────┴─────────────────────────────────────────────────────┤
│ ┌Body──────────┐ ┌Heart─────────┐ ┌Liver─────────┐       │
│ │ 6 reports    │ │ EF 40→45 %   │ │ ALT ╱╲_╱      │       │  ← organ cards w/ sparklines
│ │ last Mar 26  │ │ ▁▃▅          │ │ Grade I→II    │       │
│ └──────────────┘ └──────────────┘ └──────────────┘    (+)│
└──────────────────────────────────────────────────────────┘
```
- **Left filter rail** (from the 3DBlend viewer's options): systems (skin, skeleton, muscles, cardiovascular, respiratory, digestive, nervous…), X-ray skin, layers (current / past / labels), "only this organ".
- **Tap a marker** → bottom sheet: finding, date, quote, page, "Ask about this".
- **Organ cards** open a full chart sheet (all measurements, reference bands, descriptor timeline).
- Persistent banner: "Illustrative anatomy — not a patient-specific reconstruction."

### 2.3 Add report (+)
Sheet with two options: **Upload file** (consent → pick PDF/JPG/PNG → optional report date) and **Demo report library** (pre-generated reports for the active patient, newest-not-yet-added first — for judges). Then: progress steps (Uploading → Reading → Checking) → **one review card** (findings, quotes collapsed, Edit) → **Confirm** → auto-switch to Body tab, camera flies to organ, new marker animates.

### 2.4 Records tab
Timeline grouped by month; chips per organ; filters (organ, type, status); each row: type icon, date (report date, or "upload date" label), key findings, status. Detail page: findings + quotes + small 3D preview + "Show on body" + delete.

### 2.5 Assistant tab
Chat UI; context chip ("About: Ultrasound Mar 2026" / "All my reports"); suggestion chips; answers in 4 parts with citation chips; boundary messages styled distinctly. Gemini if key, template fallback otherwise (labelled).

### 2.6 Profile sheet
Name, date of birth, sex, height, weight, BMI (computed), blood group, known conditions/allergies (free text), units preference, demo-account switch. Stored server-side (`UserProfile`). Not used to alter 3D anatomy.

### 2.7 Visual language
- Dark clinical theme; surfaces `#0F1418 / #161E24 / #1E2830`; text `#E6EDF0`; muted `#9FB0B8`.
- **Current** `#2DD4BF` (teal, gentle pulse) · **Past** `#7C8DB5` (opacity fades with age) · **Attention/uncertain** `#F5B041` (amber, for "suspected"/unverified) · no red for findings.
- Inter (Google Fonts), 8-pt spacing, 16-px radius cards, Material 3, subtle motion (camera fly 700 ms, marker fade-in 400 ms).
- Desktop-first web (judging laptop), responsive down to tablet; phone layout = filter rail becomes a sheet.

---

## 3. 3D plan

### 3.1 One persistent viewer
Replace "one iframe per screen" with a **single Three.js app** kept alive in the Body tab (v1 reloads a 15 MB GLB per iframe). Flutter sends `SET_MODE body|heart|liver`, `SET_LAYERS`, `SET_FILTERS`, `FOCUS finding`. Other tabs show static thumbnails.

### 3.2 Models
- **Body:** existing 3DBlend `astronaut_digital_twin.glb` (systems, X-ray, heart/lung morphs) — reuse its system filters.
- **Detailed liver + heart:** sourcing options, in order:
  1. The other agent's heart/liver (already in progress) — preferred if delivered in time.
  2. Open anatomical meshes (e.g. BodyParts3D / Z-Anatomy, CC BY-SA — **licence to be verified at download**, attribution in-app).
  3. Refine in Blender via the Blender MCP: split into named parts, decimate, bake materials, export GLB (meshopt/Draco), target ≤ 8 MB each.
- **Required named parts** (so findings can target regions):
  - Liver: `LIV_RightLobe`, `LIV_LeftLobe`, `LIV_Caudate`, `LIV_Quadrate`, `GALLBLADDER`, `PORTAL_VEIN`, `HEPATIC_VEINS`, `IVC`.
  - Heart: `HRT_LV`, `HRT_RV`, `HRT_LA`, `HRT_RA`, `HRT_Septum`, valves, `AORTA`, `PULM_TRUNK`, `COR_LAD`, `COR_LCX`, `COR_RCA`, `PERICARDIUM`.
- Look: physically based materials, subsurface-like shading, rim light, soft shadow, environment map; selection outline; anatomical labels on hover.

### 3.3 Rendering findings (layers)
- Each confirmed report = one **layer**: `{reportDate, role: current|past, markers[], overlays[]}`.
- **Markers** = dot clusters ("halos") on the named part's surface (sampled points), teal for current, blue for past (older = fainter); tap → evidence.
- **Overlays** (imaging-reported only): steatosis → illustrative pale mottling texture on liver lobes; LAD stenosis → highlight `COR_LAD` + labelled cross-section inset; EF → conceptual pumping (heart morph/scale animation) + EF badge; cancer → broad anchor marker + stage text badge.
- Lab-only findings → no surface change; organ gets a thin outline + number in the chart.
- Timeline scrubber: "All" (default) or one date → shows layers up to that date.

---

## 4. Data plan (synthetic, ~10,000 records)

Generator: `datasets/generated/generate.py` (Python stdlib, fixed seed, reproducible). Output CSVs + per-report text; a small **demo pack** rendered to PDFs.

| File | Rows (approx.) | Columns |
|---|---|---|
| `patients.csv` | 1,000 | patient_id, display_name (fictional), sex, birth_date, height_cm, weight_kg, cluster |
| `reports.csv` | **10,000** | report_id, patient_id, report_date, report_type (ultrasound, lab_panel, echocardiogram, angiography, ecg, ct, pathology), title, text |
| `findings.csv` | ~25,000 | finding_id, report_id, category, organ, part, finding_code, diagnostic_status, grade, stage, value, unit, reference_range, method, evidence_quote |
| `measurements_long.csv` | ~40,000 | patient_id, date, code (ALT, AST, ALP, bilirubin, LDL, HDL, triglycerides, EF, liver_span…), value, unit, ref_low, ref_high |

Clusters (each with a time trajectory over 1–5 years, 6–14 reports per patient): healthy baseline · fatty liver stable / increasing / decreasing reported grade · elevated enzymes without imaging findings · reduced EF stable / changing · coronary narrowing (LAD/RCA) · mixed liver + heart · oncology localized (approved anchors) · "suspected" nodule then clarified · noisy/negative cases (unsupported reports, missing dates). Values drawn from realistic ranges; quotes generated from the same templates as report text so every quote verifies.

**Demo pack:** 3 hero patients (liver-focused, heart-focused, mixed) with 5–7 reports each → PDFs with an embedded report ID; these are what you add live on stage.

Import: idempotent server seeder for `patients/reports/findings` (all pre-confirmed except the hero patients' "upcoming" reports, which stay in the Demo report library). Everything labelled synthetic.

---

## 5. System design and pipeline

```mermaid
flowchart LR
  UI[Flutter Web · Riverpod] -- typed client --> SP[Serverpod endpoints]
  UI -- postMessage --> V[Persistent Three.js viewer]
  SP --> DB[(Postgres)]
  SP --> ST[Private file storage]
  SP --> EX{Extractor}
  EX -- key set --> GEM[Gemini · strict JSON]
  EX -- no key --> PRE[Pre-labelled demo extraction]
  EX --> VAL[Validator] --> REV[User review] --> MAP[Scene mapper v2]
  MAP --> BS[BodyState: layers + markers] --> UI
  SP --> TR[Organ trends] --> UI
  SP --> AI[Assistant: refusal filter → Gemini or template → citation check] --> UI
```

### 5.1 Backend changes
- Models: `UserProfile`; `MedicalFinding.part` (named organ part); `ReportLayer`/`BodyState` DTOs; `OrganTrend` DTO (series + reference band + descriptor timeline).
- Endpoints: `profile.get/update`; `body.getBodyState(patientId, mode, includePast)`; `trends.getOrganTrends(patientId, organ)`; `report.listDemoLibrary(patientId)` + `report.addDemoReport(patientId, demoKey)`; existing upload/review/history/guidance stay.
- **Scene contract v2** (`contracts/scene.v2.json`): `{version: "2.0", mode, layers:[{reportRef, date, role, sceneId, markers:[{part|anchor, findingRef, label}], overlays:[…]}], disclaimer}` — v1 stays valid for single-report views.
- Extraction: Gemini adapter (strict schema, quote flags) when key set; otherwise PDF → embedded demo ID / SHA-256 → ground-truth JSON, shown in UI as "Pre-labelled demo extraction (no AI)".
- Assistant: same refusal filter first; Gemini with only the user's selected findings + quotes; reject answers citing unknown finding IDs; template fallback.

### 5.2 Flutter changes
New shell (3 tabs, FAB, profile), feature folders `body/`, `records/`, `assistant/`, `profile/`, `add_report/`; `fl_chart` for charts; one `AnatomyHost` widget owning the persistent iframe; design tokens in `app/theme.dart`. Old screens removed after parity.

---

## 6. Build phases (each ends with a demoable gate)

| # | Phase | Exit gate |
|---|---|---|
| P1 | Dataset generator + seeder + demo pack PDFs | 10k reports in DB; hero patients load; eval tests green |
| P2 | Backend v2: part field, BodyState/layers, trends, profile, demo library | API returns layered state + trend series for hero patients (tests) |
| P3 | 3D: detailed liver + heart assets, persistent viewer, layers, halos, overlays, filters, scrubber | Hard-coded BodyState renders body/heart/liver with past vs current in browser |
| P4 | UI rebuild: shell, Body tab + organ cards/charts, + flow, Records, Profile | Full demo script works without the old screens |
| P5 | Assistant v2 (chat UI; Gemini if key, template otherwise) | Cited answers + refusals in chat |
| P6 | Polish + verification: motion, empty/error states, perf (<3 s first 3D load), tests, README/context update, rehearsal | Timed 3-minute run-through passes twice |

Scope-cut order if time runs out: P5 Gemini → scrubber → organ-part precision (fall back to whole-organ halos) → profile extras. **Never cut:** review gate, evidence quotes, past/current layers on the liver.

---

## 7. Tests to add
Generator determinism + quote verification for all 10k reports; BodyState layering (past/current, ordering, filters); trends only from compatible units; demo-library add is idempotent; assistant refuses + cites; widget tests for shell/FAB flow; browser check of each mode.

## 8. Risks
| Risk | Mitigation |
|---|---|
| No suitable detailed organ GLB in time | Use the other agent's output or open meshes; fall back to 3DBlend organs with halos |
| GLB licence unclear (3DBlend has no LICENSE file) | Confirm ownership/licence before public demo; attribution screen |
| 3D performance with three models | Single viewer, lazy-load organ GLBs, compressed meshes |
| No Gemini key | Pre-labelled demo extraction, clearly labelled |
| Judges read dots as diagnosis | Legend + disclaimer + colour = time, not severity |

## 9. Open decisions for the user
1. **Corrosion vs halo** — accept the halo/mottling approach? *(default: yes, halo)*
2. **"10,000 records"** = 10,000 reports across ~1,000 patients? *(default)* or 10,000 patients?
3. **Detailed organs** — wait for the other agent, or source open meshes now? *(default: source now, swap if theirs arrives)*
4. **Gemini key** available for live extraction/assistant? *(default: no — pre-labelled + template)*
5. **Deadline / hours left** — decides how far into P5–P6 we go.
6. Keep Synthea patients visible anywhere? *(default: no, hidden)*

---

## 10. v3 improvement plan (post-deploy, 2026-11-22) — PLAN ONLY

Live: https://mediverse.serverpod.space (project `mediverse`). Every phase ends with tests green, `cd backend/mediverse_server && serverpod cloud deploy`, and the live smoke check in §10.4.

### 10.1 Phases

| # | Phase | Why (judging) | Effort | Needs |
|---|---|---|---|---|
| P7 | Demo safety: reset + rehearsal | Live demo library is one-shot; rehearsing on live breaks the stage demo | 1 h | — |
| P8 | Fast, CDN-free 3D | Venue Wi-Fi; 15 MB body GLB + three.js from jsDelivr | 1 h | — |
| P9 | Camera capture + real AI extraction | Track fit ("Superpowers in your pocket"), the wow moment | 2–3 h | AI key |
| P10 | Serverpod showcase: streaming progress + shared view | "Use Serverpod meaningfully"; two devices reacting together | 2 h | — |
| P11 | Voice assistant | Phone mic; sponsor tool (Gnani) optional | 1–2 h | optional Gnani key |
| P12 | Real sign-in | Review checklist: authorization on every endpoint | 1.5–2 h | email sender decision |
| P13 | LLM-written assistant answers (grounded) | More natural answers, still cited | 1–1.5 h | AI key (same as P9) |
| P14 | Polish: phone layout, 3D framing/loading, heart compare | First impression on judges' phones | 1–2 h | — |
| P15 | Submission pack | Story, backup video, write-up | 1 h | — |

**Order:** P7 → P8 → P15 rehearsal (must) → P9 → P13 → P10 (wow) → P14 → P11 → P12 (if time). Cut from the end. P8 (viewer/assets) and P7 (server + profile sheet) touch different files and can run in parallel; P9 and P13 share the extraction/explainer services, so do them in sequence.

### 10.2 Phase details

**P7 Demo safety**
- Server: `ReportService.resetDemoLibrary(session, patient)` deletes the patient's reports whose `fixtureKey` is in that patient's demo library, through the existing delete path (findings, visualization state, guidance messages, stored file). New `report.resetDemoLibrary(patientId)`: `requireLogin`, owner check, synthetic patients only.
- Flutter: Profile sheet → "Reset demo reports for this patient" with a confirm dialog (says what is deleted; synthetic data only).
- Tests: add → reset → library shows `added: false`, other reports untouched, another account is denied.
- Gate: on live, add Ava's ultrasound, reset, add again — works twice.

**P8 Fast, CDN-free 3D**
- Compress the body GLB with `npx gltfpack -cc -kn -km -ke` (meshopt; keep node names, materials, extras — the contract relies on node names and `default_visible`). Script it in `tool/sync_anatomy_assets.sh`; viewer calls `GLTFLoader.setMeshoptDecoder`. Verify every node in `astronaut_visualization_contract.json` still exists.
- Vendor three.js 0.170 (`three.module.js` + GLTFLoader, OrbitControls, RoomEnvironment, MeshSurfaceSampler, meshopt decoder) into `web/anatomy/vendor/`; point the import map there.
- `#status` shows load progress from GLTFLoader `onProgress`.
- Gate: body GLB ≤ 5 MB; 3D works with jsDelivr blocked; first view < 3 s on a fast connection.

**P9 Camera capture + real AI extraction**
- Flutter: add `image_picker`; Add-report sheet gets "Take a photo of a report" (mobile browsers open the camera; desktop falls back to file pick) → existing consent → upload → analyze flow as JPEG.
- Server: `GeminiExtractionAdapter` already exists and is selected when `GEMINI_API_KEY` / password `geminiApiKey` is set. Set it with `scloud password set geminiApiKey` (never in code or Git). Confirm the adapter sends images as inline data; image quotes have no text layer, so they stay flagged "check against the document" (existing rule).
- Safety unchanged: AI output → validator → user review → `SceneMapper`; AI never drives the 3D.
- Tests: run the 14-document eval set through Gemini and record accuracy vs labels; photo of a printed demo report → correct findings with quotes.
- Gate: phone photo → review card → Confirm → 3D updates on the live site.

**P10 Serverpod showcase**
- (a) Streaming progress: `Stream<ProcessingEvent> report.watchProcessing(reportId)` (Uploading → Reading → Checking → Ready / Failed); add-report flow shows a live stepper instead of a spinner.
- (b) Shared view: `ViewSession` table (6-char join code, host owner, patient, expiry 2 h, ended flag). Host publishes viewer state (mode, timeline cutoff, focus, compare) on a Serverpod message channel; `Stream<ViewState> share.follow(code)` lets a guest device mirror the Body tab read-only. Guest gets only that patient's BodyState while the session is live; host can end it.
- Gate: laptop host + phone guest — mode/timeline changes appear on the phone within ~1 s; ended/expired code is refused.

**P11 Voice assistant**
- Step 1 (no key): browser Web Speech API via `package:web` — mic button to dictate the question (where supported), speaker button to read the answer.
- Step 2 (optional): Gnani voice through a server-side proxy endpoint (key stays on the server).
- Gate: spoken "What changed since my previous report?" → cited answer read aloud; refusals still apply.

**P12 Real sign-in**
- Add `serverpod_auth_idp` 4.1.2 (server + Flutter) email sign-in; migration; map the auth user id to `ownerId`. Keep demo identities behind `MEDIVERSE_DEMO_IDENTITIES` for judges.
- Optional: on first sign-in, copy one synthetic hero patient into the new account so it isn't empty.
- Needs: an email sender for verification codes in production (decision below).
- Gate: sign up → verify → own data only; T11 cross-user denial still passes.

**P13 LLM-written assistant answers**
- `LlmExplainer` adapter: input = the selected report's confirmed findings + quotes + the existing comparison; strict JSON (four sections + citation keys). Refusal filter runs first; answers citing unknown finding keys are rejected → template fallback. UI label "AI-written explanation (Gemini)".
- Tests: refusals unchanged; unknown citation → fallback; no key → template.

**P14 Polish**
- Phone width (375 px): compact app bar (icon-only mode switch + add), filter sheet, horizontally scrollable organ cards.
- 3D: heart framing includes the aortic arch (frame chambers + trimmed vessels), loading progress, collapsible notes box.
- Optional heart Compare (earliest vs latest heart imaging), empty states for a brand-new account.

**P15 Submission pack**
- Timed 3-minute rehearsal twice (live site), screen-recorded backup video, slides/write-up (problem, users, demo, safety story, Serverpod usage, what's next), screenshots, feedback form. Note the Serverpod Cloud trial end date.

### 10.3 Decisions needed before starting
1. **AI provider + key** for P9/P13: Gemini (free tier) *(default)* or the hackathon's Adaption credits.
2. **Voice (P11):** browser speech only *(default)*, or also Gnani (needs their API access).
3. **Real sign-in (P12):** do it now or keep demo identities *(default: keep, if time is short)*; if now, which email sender for codes.
4. **Hours left** → cut line in §10.1 order.

### 10.4 Live smoke check after every deploy
`scloud status live` = Running · `curl https://mediverse.serverpod.space/assets/assets/config.json` → cloud API URL · Ava: Liver mode + Compare · Rohan: Heart mode with LAD plaque · Assistant answer with citations · `scloud log --since 10m` has no errors.
