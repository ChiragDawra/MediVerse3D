# MediVerse 3D — Complete Product Requirements Document (PRD)

**Working product name:** MediVerse 3D  
**Tagline:** *From medical reports to a body you can understand.*  
**Document version:** 1.0 — Hackathon implementation baseline  
**Prepared:** 22 November 2026  
**Product type:** Patient-facing educational health-report companion (prototype)  
**Target:** Flutter Web MVP, with mobile-compatible architecture  
**Core stack:** Flutter + Dart + Riverpod; Serverpod 4 + PostgreSQL; a controlled Three.js/GLB anatomy viewer; one server-side multimodal AI provider  
**Primary audience:** General users trying to understand their own reports and track previously reported findings  
**Status:** Proposed build specification, not a clinically validated medical product

> **Critical safety boundary:** MediVerse 3D explains what a medical report says. It does **not** diagnose disease, reconstruct patient-specific anatomy from a text report, determine cancer spread, recommend medication/dosage, or replace a qualified clinician. Every 3D change is an **educational illustration** linked to explicit source evidence.

---

## 1. Executive summary

MediVerse 3D is a Flutter application where people upload medical reports (PDF or image), review AI-extracted findings, explore a **report-linked 3D human body**, and build a chronological history of their results. The initial supported categories are:

1. **Liver health:** A detailed liver model showing illustrative states for explicitly reported fatty liver/steatosis and, if supported by the asset, reported cirrhotic changes.
2. **Heart health:** A detailed heart model showing anatomical location and explanatory overlays for explicitly reported coronary narrowing, or an educational explanation of ejection fraction (EF).
3. **Cancer-related findings:** A full-body locator that highlights the **documented primary site** and any **explicitly documented secondary sites**. Reported stage, grade, TNM, and size appear as text, not as guessed anatomy.

The differentiator is **evidence-linked report-to-anatomy interaction**: users can tap a 3D highlight to see the exact finding, its plain-language explanation, the original sentence/page that justified it, and relevant values over time.

The concept is intentionally **not** an open-ended disease simulator. AI extracts structured findings; a validated scene mapper decides which prebuilt visual states to display.

### 1.1 Product vision

Make health reports easier to understand by joining three views of the same information:

**Original report → Structured finding → Interactive anatomical explanation**, with previous reports available for comparison.

### 1.2 Core value proposition

- **See where:** Understand the organ/body region mentioned in a report.
- **See what was reported:** Explore a clear illustration, not an invented patient-specific lesion.
- **See what changed:** Compare explicit measurements and findings from earlier reports.
- **Know what to ask:** Receive careful, report-grounded explanations and suggested questions for a clinician.

### 1.3 Single demo promise

> Upload a synthetic fatty-liver report. Within a few steps, the user sees the liver selected on a 3D body, opens the detailed liver model, reads the source-backed finding, compares it with an older report, and asks the AI what the terms mean.

---

## 2. Hackathon requirements and implementation assumptions

The supplied **HackBriven × Serverpod Participant Build Guide** calls for a Flutter/Dart application, Riverpod state management, a Serverpod 4 backend, and PostgreSQL. It recommends **at most four demonstrable MVP features** and a **three-minute demo**. It also describes `serverpod quickstart`, `serverpod start`, the generated client, migrations, and Serverpod Cloud deployment.

Accordingly, this PRD assumes **Serverpod is required**, rather than using Firebase, Supabase, or an independent Python/Node backend. If the organizer explicitly permits an alternative, the domain model and scene JSON remain reusable. **Do not add a separate Python microservice in the hackathon MVP** unless a necessary capability cannot be implemented in Dart or through a direct provider API.

**Track caveat:** The shared guide describes sponsor tracks around shared-device experiences, phone sensors, and location-based stories; it is not a healthcare-only brief. A phone-camera/report-capture workflow may suit its “Superpowers in your pocket” direction, but eligibility should be confirmed from the event's official judging rules.

### 2.1 Delivery targets

| Tier | Outcome | Required for judging? |
|---|---|---|
| **P0 — Demo must work** | A complete upload → extraction review → 3D liver visualization → history → grounded explanation path | **Yes** |
| **P0 — Three-category coverage** | Heart and cancer samples produce meaningful, safe, distinct 3D scenes | **Yes, using curated reports** |
| **P1 — Better UX** | Working sign-in, multiple users, PDFs and images, polished transitions, camera capture | If time permits |
| **P2 — Post-hackathon** | Native Android/iOS production testing, broad clinical coverage, clinician portal, real-world validation | No |

**Platform choice:** **Flutter Web first** for rapid development and reliable desktop/phone-browser demonstration. The 3D renderer will be a custom Three.js scene embedded into the Flutter web interface; native mobile support can be layered on later via a WebView adapter. A Flutter Web app still satisfies a Flutter stack requirement, but check whether the event explicitly mandates an APK.

---

## 3. Problem statement

Medical reports typically present numerical measurements, anatomical terms, imaging impressions, staging labels, and abbreviations without an intuitive way for a layperson to connect them to the human body. Users may receive several reports over months yet lack a cohesive view of their history. Generic medical chatbots can summarize a report, but rarely connect a specific reported finding to a trustworthy anatomical illustration and its source evidence.

**Problem to solve:** How can a general user accurately understand **where** a documented finding is, **what the report actually states**, and **what changed since previous reports**, without mistaking AI output for a diagnosis?

### 3.1 User frustrations

- “My ultrasound says fatty infiltration. What part of my body is involved?”
- “My echo report has an EF number. What does that measure?”
- “The oncology report says Stage II and left breast; does the app know exactly where a tumor is?”
- “I have reports from two different dates. What, if anything, can I compare?”
- “I need a simple explanation, but I also want to check the original report.”

### 3.2 Users and stakeholders

| Persona | Need | Exclusion |
|---|---|---|
| Patient/general user | Upload report, locate terms on body, track history, understand language | Cannot receive a definitive diagnosis or treatment plan |
| Caregiver with permission | Help interpret a relative's report | No access without owner authorization |
| Hackathon evaluator | Witness a distinctive, responsive report-to-3D workflow | Does not need hospital integration |
| Clinician (future) | Review, correct, or approve explanations | Not required for MVP |

---

## 4. Objectives, non-goals, and measurable success

### 4.1 Objectives

1. Convert supported reports into typed, source-backed JSON.
2. Select the corresponding body/organ/overlay from **predefined 3D states**.
3. Preserve a user's earlier reports and present safe, explicit comparisons.
4. Let users ask questions with answers grounded in their own extracted report data.
5. Deliver a visually compelling yet medically cautious three-minute demo.

### 4.2 Non-goals (must not attempt in the MVP)

- AI generation of original, patient-specific 3D organs from a text/PDF report.
- CT/MRI segmentation or DICOM reconstruction.
- Detecting cancer from normal blood tests or from an image that lacks a clinical diagnosis.
- Inferring cancer stage or metastases from a tumor's appearance or from stage alone.
- Predicting future disease progression or survival.
- Prescribing drugs, diets, doses, or treatments.
- Broad coverage of every organ and every disease.
- A clinician-certified medical device claim.

### 4.3 Success metrics (prototype targets, not clinical performance claims)

| Metric | Target | How to test |
|---|---|---|
| Main demo success | 3/3 curated samples reach the correct category and scene | One liver, one heart, one cancer report |
| Extraction accuracy | ≥90% correct on a **small, labeled synthetic test set**, reported with sample size | Manual field-by-field checks; not clinical validation |
| Evidence traceability | 100% of visual findings have an original report quote/page | Inspect generated cards |
| Unsupported case safety | 100% of unsupported/ambiguous findings show **no invented disease illustration** | Negative test reports |
| History persistence | Two reports for the same demo user survive refresh/restart | Reopen timeline |
| AI grounding | No fabricated values or unsupported medical claims in prepared evaluation questions | Manual review of scripted questions |
| Visual UX | Rotate/zoom/view selected organ without UI lockup on the demo machine | Manual browser test |
| Three-minute story | A stranger can follow the entire demo | Timed dry run |

---

## 5. MVP scope — exactly four product features

### F1. Report ingestion and verified extraction — **P0**

**User story:** As a user, I can upload a report and review the extracted findings before they become part of my health history.

**Acceptance criteria:**

- Accept supported PDFs, JPG, or PNG through a file picker; phone-camera capture is a P1 enhancement.
- Reject unsupported formats, files exceeding a configurable size limit (suggested initial limit: 10 MB), or unreadable documents with clear errors.
- On the server, send the document to **one selected multimodal document-capable AI provider**, using its officially supported PDF/image input.
- Request structured JSON constrained to supported categories, findings, and source evidence.
- Validate schema, units, dates, evidence text, supported scene keys, and obvious contradictions.
- Show a **“Review extracted information”** screen; user can correct fields, or mark them unverified.
- Persist a record only when the user confirms; label manually changed fields as edited.
- When parsing is uncertain or unsupported, show the actual text and “No supported 3D depiction” rather than guessing.

### F2. Report-linked interactive 3D anatomy — **P0 / centerpiece**

**User story:** As a user, I can see the organ or documented body region related to my report and explore an illustration of the reported finding.

**Acceptance criteria:**

- Default to a rotatable full-body model/silhouette with clickable liver and heart anchors.
- Liver finding focuses the camera on a detailed liver asset; heart finding opens a detailed heart asset.
- Supported visual overlays change based on the **validated finding code**, not free-text AI commands.
- Cancer-related findings highlight only report-described location(s), with stage shown as an **explicitly reported text badge**.
- Every overlay opens a source citation and educational note.
- Neutral state, loading state, and unknown-finding fallback work.
- Display “Illustrative anatomy — not a patient-specific reconstruction” in/near every disease view.

### F3. Report history and change tracking — **P0**

**User story:** As a user, I can see previous reports and compare supported measurements or reported descriptors across dates.

**Acceptance criteria:**

- A timeline lists dates, report types, source files, findings, and review status.
- Selecting two reports shows **side-by-side findings** for the same organ/category.
- When the measurement is genuinely comparable (same measure + normalized units), display a trend, e.g., EF 45% → 50% or ALT 85 U/L → 62 U/L; retain reference ranges and dates.
- If only categorical descriptors are available (e.g., “grade I steatosis” then “grade II steatosis”), show **“different reported descriptions”** rather than concluding the disease progressed clinically.
- Never infer tumor spread or improvement from cancer stage alone.
- If dates, units, techniques, or sources are incompatible, clearly mark **not directly comparable**.

### F4. Grounded AI health explainer — **P0**

**User story:** As a user, I can ask what the report's terminology means and get a simple, cautious, source-linked explanation.

**Acceptance criteria:**

- AI receives **only the signed-in user's selected report findings**, minimal source text, relevant history, and a strict educational instruction.
- Answers cite the report's finding ID, quoted sentence, and/or page where applicable.
- Guidance includes: plain-language explanation, “what this report does/does not establish,” and questions to ask the doctor.
- Unsupported questions or demands for diagnosis/treatment receive a clear boundary and a suggestion to contact a clinician.
- No drug, dosage, prognosis, or emergency triage instructions generated from unverified report interpretation.
- The user can open the original document/source quotation from the answer.

**Infrastructure, not a fifth headline feature:** Authentication, storage, security, loading/error states, and a demo-user/synthetic-data mode support all four features.

---

## 6. Medical coverage and deterministic visualization rules

### 6.1 Liver health — detailed model

| Supported report finding | Source example | Allowed 3D response | What must NOT happen |
|---|---|---|---|
| Fatty liver / hepatic steatosis | “Grade II fatty infiltration of liver” | Focus liver, show **illustrative** fat/texture overlay and reported grade label | Infer exact percentage of fat or fabricate microscopic changes |
| Explicit cirrhotic morphology | “Nodular hepatic contour consistent with cirrhosis” | Switch to a **pre-authored illustrative** nodular surface model if available | Infer cirrhosis from isolated ALT/AST elevations |
| Elevated liver enzymes only | “ALT 96 U/L, AST 71 U/L” | Highlight liver as related organ; explain numbers in a data panel; **no physical damage morph** | Turn liver dark, cracked, or damaged without imaging support |
| Liver lesion not characterized | “Focal hepatic lesion, indeterminate” | Show an **unlocalized finding card** attached to liver, with uncertainty | Label the lesion cancer or invent exact coordinates |

**Initial asset states:** `liver_neutral`, `liver_steatosis_illustrative`, `liver_nodular_illustrative` (optional if an adequate model exists).  
**Model detail:** Separate liver lobes if assets permit, recognizable hepatic silhouette, educational texture/lighting.  
**Avoid:** The term “corrosion,” which is not a suitable generic medical representation of liver disease.

### 6.2 Heart health — detailed model

| Supported report finding | Source example | Allowed 3D response | What must NOT happen |
|---|---|---|---|
| Coronary artery narrowing | “70% proximal LAD stenosis” in angiography | Highlight named artery **if asset has that vessel**, demonstrate a separately labeled cross-sectional narrowing illustration | Infer a precise plaque model or show narrowing in unrelated arteries |
| Ejection fraction | “LVEF 40%” in echo report | Focus heart, show **educational pumping animation** and explicitly reported EF value | Claim animation represents the patient's actual contraction or infer ischemic blockage |
| Reported enlarged heart | “Cardiomegaly” | Highlight heart and explain the finding; optional conceptual normal/enlarged comparison | Scale heart to a fabricated patient-specific size |
| Non-specific abnormal ECG | “Non-specific ST-T changes” | Text explainer plus neutral heart focus if useful | Create a blocked vessel or diagnose a heart attack |

**Initial asset states:** `heart_neutral`, `coronary_lad_highlight` (only if named mesh exists), `heart_pumping_education`.  
**MVP recommendation:** Support **EF** first because it is easier to show reliably, and **LAD narrowing** as a second, visually striking scripted report.

### 6.3 Cancer-related reports — full-body locator

| Reported information | UI representation | Rule |
|---|---|---|
| Confirmed tumor diagnosis with named primary site | Body-region highlight + marker at an **approximate illustrative anchor** | Show label “Illustrative location,” never exact tumor coordinates |
| Report explicitly names stage (e.g., Stage II) | Text badge “Stage II, as reported on [date]” | Stage is **metadata**, not a map of how much of the body is affected |
| Pathology grade | Separate grade badge | Never equate grade with stage |
| Tumor size | Numeric card with units | Do not automatically scale the 3D marker to millimeters unless explicitly marked “not to scale” |
| Named metastatic site on a report | Additional body-region marker | Only show a site **explicitly named as metastatic** in the source |
| “Suspicious for malignancy” / inconclusive | Amber uncertainty card, optional neutral organ highlight | Do **not** label cancer as confirmed |
| Cancer stage or diagnosis without localizable site | Stage/diagnosis explanation card; generic body view without positional marker | Do not guess origin or spread |

**MVP supported localization anchors (small approved allowlist):** left/right breast, left/right lung, liver, colon/abdomen (broad), brain/head, and prostate/pelvis. Use correct laterality only when documented. Begin with **two verified synthetic oncology examples**, e.g., “left breast, upper outer quadrant” and “right upper lung lobe”; the full-body renderer may map to a broad anatomical region rather than a literal millimeter coordinate.

**Absolutely critical:** **Stage IV cannot automatically turn the full body red or generate metastasis markers.** The stage is a clinical classification, and exact involved sites must come from the report itself.

### 6.4 Three-dimensional scene vocabulary

Use a strictly validated enumeration rather than arbitrary model instructions:

```text
BODY_OVERVIEW
LIVER_NEUTRAL
LIVER_STEATOSIS_EDUCATIONAL
LIVER_NODULAR_EDUCATIONAL
HEART_NEUTRAL
HEART_EF_EDUCATIONAL
HEART_LAD_STENOSIS_EDUCATIONAL
CANCER_PRIMARY_SITE_MARKER
CANCER_REPORTED_SECONDARY_SITE_MARKER
UNSUPPORTED_TEXT_ONLY
```

A scene key is accompanied by explicit target organ, named anchor, overlays, labels, source references, and warning text. Unsupported keys are rejected server-side and render as `UNSUPPORTED_TEXT_ONLY`.

---

## 7. End-to-end user journeys

### Journey A — new liver report

1. User signs in or enters the **synthetic-data demo**.
2. Home shows a simple body overview and **Upload report** button.
3. User selects a liver ultrasound PDF/image.
4. App shows processing progress (uploading → extracting → validating).
5. Review screen shows: “Liver — reported fatty infiltration, grade II” plus exact source excerpt and page.
6. User confirms the extraction.
7. Full body highlights the liver and camera moves to it.
8. A detailed 3D liver with educational steatosis overlay appears.
9. User taps the liver to read the explanation and view source evidence.
10. User opens timeline and compares the current report with an older one.
11. User asks: “What does grade II mean in this report?” AI explains cautiously, with source backing and questions for a doctor.

### Journey B — heart report

1. Upload or select a synthetic echocardiogram report explicitly stating **LVEF 40%**.
2. Confirmation screen extracts EF and report date.
3. Heart model becomes the main focus; a non-patient-specific pumping animation explains the **concept** of EF.
4. A card shows **“Reported LVEF: 40%”** and cites the report sentence.
5. Historical EF values, if available and comparable, appear as a date-labeled trend.

### Journey C — cancer report

1. Upload or select synthetic pathology/imaging text explicitly identifying a **left breast primary site**, with a **reported stage**.
2. Full-body model places a **broad left-breast educational marker**; stage appears on a separate card.
3. User opens the source quote.
4. When the report does not name metastases, **no secondary markers appear**, regardless of the stage.
5. If the report only says “suspicious,” show **unconfirmed** status instead of cancer visualization.

### Journey D — incomplete report

1. User uploads an unrelated or poor-quality report.
2. System says “We could not reliably identify a supported anatomical finding.”
3. Original document and any safe extracted text remain reviewable.
4. No invented lesion, organ damage, or staged cancer scene appears.

---

## 8. Screens, navigation, and information architecture

### 8.1 Screen list

| Screen | Essential elements | Priority |
|---|---|---|
| Sign-in / Demo entry | Sign in; explicit synthetic-demo option | P0 |
| Dashboard / Body Atlas | 3D body, selected organ, recent reports, upload CTA | P0 |
| Upload Report | File picker, file type/size checks, consent for AI processing | P0 |
| Extraction Review | Report date/type; finding cards; evidence quote; accept/edit/unverified | P0 |
| Detail Viewer | Large 3D organ/body; rotate/zoom; source-backed hotspot panel | P0 |
| History | Report timeline; by organ; select two for compare; numeric trends | P0 |
| AI Explainer | Conversation about selected reports; citations; suggestion chips | P0 |
| Settings / Privacy | Delete report, retention notice, sign-out | P1 |

### 8.2 Navigation

Bottom or side navigation: **Body**, **Reports**, **History**, **Ask AI**. The organ view opens in-place from Body/Reports. Keep the current report ID in state so that the viewer, timeline, and AI conversation all refer to the same report.

### 8.3 UI principles

- Clinical-but-accessible palette with neutral anatomy and **one accent** for a selected finding; do not use red indiscriminately.
- Put original evidence one tap away from every visualization.
- Label diagnosis confirmation status clearly: **documented / suspected / unspecified**.
- Never present a model-generated statement as equivalent to a clinician-verified assessment.
- Use readable units and dates; prefer plain language before technical terms.
- Make 3D optional: every finding remains understandable in 2D/text if WebGL fails.
- Avoid alarming animations or exaggerating the apparent severity of an unknown condition.

---

## 9. Proposed technical architecture

```mermaid
flowchart TD
    A[Flutter Web UI + Riverpod] -->|Authenticated typed client| B[Serverpod 4 endpoints]
    A --> C[Embedded 3D anatomy iframe]
    B --> D[(PostgreSQL)]
    B --> E[Private report file storage]
    B --> F[AI extraction / explanation adapter]
    F --> G[Multimodal AI provider]
    F --> H[Schema + evidence validator]
    H --> D
    D --> I[Deterministic scene mapper]
    I -->|SceneConfig DTO| B
    B --> A
    A -->|Validated SceneConfig only| C
    C -->|selected anchor / hotspot| A
```

### 9.1 Recommended layers

1. **Flutter client:** Navigation, forms, file selection, review/confirmation, timeline, charts, AI chat, Web 3D embedding. Use Riverpod for `AsyncValue` states.
2. **Serverpod backend:** Authentication, ownership enforcement, upload session, analysis orchestration, schema validation, scene mapping, history comparison, AI prompt constraints.
3. **PostgreSQL:** Users, reports, structured findings, measurements, review metadata, AI interaction references.
4. **Private storage:** Raw reports, preferably with minimized retention for the hackathon.
5. **AI adapter:** One server-only provider; multimodal input for PDF/images, JSON-schema output; separate extraction and explanation prompts.
6. **3D runtime:** An isolated Three.js viewer containing existing licensed GLB assets, named mesh groups, predefined conditions, camera moves, markers, and hotspots.

### 9.2 Why embed Three.js rather than write all 3D in Flutter?

Flutter is the application framework, but sophisticated mesh/material/overlay control is easier and more predictable with an existing Three.js renderer. Flutter Web officially supports embedding web content with `HtmlElementView`. The viewer is a controlled component, not a second independent product.

**Preferred hackathon route:**

- `mediverse_3d_flutter/web/anatomy/index.html` and bundled JS/assets.
- Embed an `<iframe>` with `HtmlElementView` in Flutter Web.
- Flutter sends a validated `SceneConfig` through an origin-checked `postMessage` bridge.
- Viewer returns only allowlisted UI events, such as `HOTSPOT_SELECTED`.
- Same-origin files, no report text or patient identifier passed to the iframe; only scene key, generic labels, and non-sensitive measurements needed for display.
- For Android/iOS later, use a platform-adapted WebView wrapper around the same local viewer.

**Simpler fallback:** Flutter's `model_viewer_plus` displays GLB models and supports common navigation on Android/iOS/web. It is a useful fallback **only if** custom mesh selection and condition-specific overlays prove too slow. A dedicated Three.js scene is preferred for the intended interactions.

### 9.3 Important rendering limitation

A generic whole-body GLB often lacks meaningful internal mesh names. Do **not** expect an arbitrary model to have selectable “heart” and “liver” nodes. Verify assets **before** building extraction:

- Full-body overview: lightweight silhouette with known clickable anchor positions.
- Liver: separate detailed GLB and 1–2 pre-authored visual variants.
- Heart: separate detailed GLB, readable chambers/vessels if possible.
- Cancer location markers: stable, manually defined body-region anchor map.

A single full-body model does not need to contain high-resolution versions of all organs.

---

## 10. Project structure (proposed; keep generated structure intact)

```text
mediverse_3d/
├── pubspec.yaml                       # generated workspace, if present
├── mediverse_3d_server/
│   ├── lib/src/
│   │   ├── endpoints/
│   │   │   ├── report_endpoint.dart
│   │   │   ├── history_endpoint.dart
│   │   │   ├── guidance_endpoint.dart
│   │   │   └── scene_endpoint.dart
│   │   ├── models/                    # Serverpod .spy.yaml declarations
│   │   ├── services/
│   │   │   ├── report_analysis_service.dart
│   │   │   ├── ai_provider_adapter.dart
│   │   │   ├── finding_validator.dart
│   │   │   ├── scene_mapper.dart
│   │   │   └── measurement_normalizer.dart
│   │   └── generated/                 # do not edit
│   ├── config/
│   └── migrations/
├── mediverse_3d_client/               # generated; do not edit
└── mediverse_3d_flutter/
    ├── lib/
    │   ├── app/
    │   ├── core/
    │   ├── features/
    │   │   ├── auth/
    │   │   ├── reports/
    │   │   ├── anatomy/
    │   │   ├── history/
    │   │   └── guidance/
    │   ├── providers/
    │   └── widgets/
    ├── web/anatomy/
    │   ├── index.html
    │   ├── viewer.js                   # or bundled output
    │   └── assets/
    │       ├── body.glb
    │       ├── liver.glb
    │       ├── heart.glb
    │       └── other_preapproved_assets/
    └── test/
```

**Inspect the actual project created by `serverpod quickstart` before editing.** Serverpod version-specific generated paths may differ. Never manually edit generated client/protocol files. Only add feature code in the appropriate extension points.

---

## 11. AI document processing design

### 11.1 Pipeline

```text
Report file
  → size/type/consent checks
  → private upload to Serverpod storage
  → document-capable AI extraction (PDF/image)
  → JSON Schema parse
  → deterministic validator and normalization
  → user review / correction
  → save structured findings and report metadata
  → deterministic scene mapping
  → 3D view + history + grounded AI explainer
```

### 11.2 Extraction service: engineering rules

1. **Choose one provider.** Gemini's official documentation supports PDF document understanding and structured JSON output; a comparable provider can be substituted behind an interface. Confirm rate limits, pricing, and data-handling terms **before uploading real health reports**.
2. All AI provider keys remain on **Serverpod**, not in the Flutter app or 3D iframe.
3. The extraction prompt asks for literal, supported facts only. Unstated values must be `null`.
4. Each extracted finding must include a **verbatim evidence quote**, page or approximate source location, and normalized field.
5. Require categorical statuses such as `confirmed`, `suspected`, `not_specified`; do not trust a model's self-reported confidence score as calibration.
6. Validate the quote against extracted text where available. For image-only/OCR documents, flag quotation verification for user review.
7. Store original units as reported and normalized units as separate fields. Never silently mix `%`, `mm`, `cm`, `U/L`, or dates.
8. Keep LLM output separate from the accepted clinical record: `draft_extraction` vs `user_confirmed_finding`.
9. Any validator failure results in a **review-required or text-only state**.
10. Never use a free-form LLM response as arbitrary JavaScript, mesh coordinates, or executable scene instructions.

### 11.3 Strict extraction prompt outline

```text
You extract literal information from a medical report for an educational application.
Return JSON matching the provided schema and only the allowed vocabulary.
Do not diagnose, infer cancer stage, infer metastases, infer organ damage from
abnormal labs, invent measurements, or guess precise anatomical coordinates.
If a value or location is not explicitly present, set it to null.
For every finding, include an exact supporting quote and page if determinable.
Differentiate confirmed diagnosis from suspected or indeterminate findings.
If the report is unsupported, mark the finding as unsupported.
Do not give treatment advice.
```

### 11.4 Example validated output (fictional synthetic report)

```json
{
  "schema_version": "1.0",
  "report_id": "demo_liver_002",
  "report_type": "ultrasound",
  "report_date": "2026-11-20",
  "report_date_status": "reported",
  "processing_status": "needs_user_review",
  "findings": [
    {
      "finding_id": "f1",
      "category": "liver",
      "organ": "liver",
      "finding_code": "hepatic_steatosis",
      "diagnostic_status": "reported",
      "laterality": null,
      "site_description": "liver",
      "reported_grade": "II",
      "reported_stage": null,
      "measurements": [],
      "evidence": {
        "quote": "Grade II fatty infiltration of liver.",
        "page": 1
      },
      "visualization_key": "LIVER_STEATOSIS_EDUCATIONAL",
      "review_required": false
    }
  ]
}
```

**Validation note:** This example is intentionally smaller than the full production schema. The **backend**, not the model, must decide whether `visualization_key` is allowed for the parsed combination. An AI-proposed key is a suggestion to validate, not authorization to render.

### 11.5 Proposed finding object fields

| Field | Type | Requirement |
|---|---|---|
| `finding_id` | UUID/string | Unique within report |
| `category` | enum | `liver`, `heart`, `cancer`, `unsupported` |
| `organ` | enum/string | Null if unknown; allowlist for displayed anchors |
| `finding_code` | enum | One of supported findings or `unknown` |
| `diagnostic_status` | enum | `reported`, `confirmed`, `suspected`, `indeterminate`, `not_specified` |
| `laterality` | nullable enum | `left`, `right`, `bilateral`, `not_specified` |
| `site_description` | nullable string | Exact reported subsite (not guessed) |
| `reported_stage` | nullable string | Store only if explicit; never infer |
| `reported_grade` | nullable string | Distinct from stage |
| `measurements[]` | array | Name, original value/unit, normalized value/unit, source quote |
| `evidence` | object | Quote, page, optional text offsets |
| `visualization_key` | enum | Generated by validated mapping, not blindly accepted from AI |
| `review_required` | boolean | True if ambiguous/conflicting/low-quality |

### 11.6 Fallbacks

- **PDF input fails:** User can upload a clear image or paste report text; do not fabricate an extraction.
- **Provider unavailable:** Show saved sample reports and allow text-only manual entry; do not pretend AI succeeded.
- **Unsupported category:** Keep the uploaded record but show “Text explanation only — no supported 3D state.”
- **Conflicting values:** Surface both source excerpts and require correction.
- **Missing report date:** Use upload date for sorting but label clearly as **upload date**, not clinical measurement date.

---

## 12. 3D scene controller specification

### 12.1 Design principle

The **backend returns a validated declarative scene**, and the front-end applies it using a small library of known animations, assets, and overlays.

```json
{
  "scene_schema_version": "1.0",
  "scene_key": "HEART_EF_EDUCATIONAL",
  "asset": "heart.glb",
  "camera_preset": "heart_closeup",
  "highlight_anchors": ["heart"],
  "overlays": [
    {
      "overlay_key": "generic_pumping_explanation",
      "mode": "educational_animation",
      "label": "Conceptual illustration; not actual patient motion"
    }
  ],
  "finding_ids": ["f_heart_1"],
  "labels": ["Reported LVEF: 40%"],
  "disclaimer": "Educational anatomy; not a patient-specific reconstruction"
}
```

### 12.2 Renderer responsibilities

- Load asset once and cache for quick transitions.
- Resolve `scene_key` and named mesh/anchor from an allowlist.
- Animate camera orbit/zoom to approved camera preset.
- Highlight organs with controlled material changes.
- Add/remove only approved overlay meshes, labels, and markers.
- Render user-controlled orbit/zoom with safe limits.
- Emit `HOTSPOT_SELECTED` with a **finding ID**, letting Flutter display its source card.
- Return graceful `VIEWER_UNAVAILABLE` on low-end hardware or WebGL failure.

### 12.3 Conceptual control flow

```dart
final parsed = await reportAnalysisService.extract(uploadedFile);
final validated = findingValidator.validate(parsed);
final confirmed = await reviewFlow.confirm(validated);
final scene = sceneMapper.fromConfirmedFindings(confirmed.findings);
// Flutter then sends the validated scene to the embedded viewer.
```

```javascript
// Pseudocode: the actual bridge and asset loading depend on the implementation.
const ALLOWED_SCENES = new Set([
  'BODY_OVERVIEW', 'LIVER_NEUTRAL', 'LIVER_STEATOSIS_EDUCATIONAL',
  'HEART_NEUTRAL', 'HEART_EF_EDUCATIONAL',
  'CANCER_PRIMARY_SITE_MARKER', 'UNSUPPORTED_TEXT_ONLY'
]);

function applyScene(scene) {
  if (!ALLOWED_SCENES.has(scene.scene_key)) {
    return showTextOnlyFallback();
  }
  hideAllConditionOverlays();
  selectAssetAndCamera(scene);
  showOnlyApprovedOverlays(scene);
}
```

### 12.4 Three.js asset acceptance gate

Before choosing a model, verify: correct anatomy to the extent needed for an educational illustration; clear usage/license terms; known scale/orientation; GLB load success; predictable names/anchors; acceptable polygon count; working rotation/zoom; and a fallback screenshot/2D diagram.

**Do not spend half the event modeling a heart from scratch.** The differentiator is the mapping and explanation, not self-created polygons. Record license/attribution for every bundled asset. Commercial-use rights and derivative rules vary by source; they must be checked individually.

---

## 13. Data model and storage

### 13.1 Entity overview

```mermaid
 erDiagram
     APP_USER ||--o{ MEDICAL_REPORT : owns
     MEDICAL_REPORT ||--o{ FINDING : contains
     FINDING ||--o{ MEASUREMENT : records
     MEDICAL_REPORT ||--o{ REVIEW_EVENT : audited_by
     APP_USER ||--o{ GUIDANCE_MESSAGE : asks
     MEDICAL_REPORT ||--o{ GUIDANCE_MESSAGE : grounds
```

| Entity | Essential fields |
|---|---|
| `AppUser` | `id`, Serverpod auth-user reference, created timestamp, preferences |
| `MedicalReport` | `id`, owner ID, upload timestamp, report date nullable, report type, storage key, processing state, source hash, consent version |
| `Finding` | `id`, report ID, category, code, site, laterality, diagnostic status, reported grade/stage, evidence quote, evidence page, review status |
| `Measurement` | `id`, finding ID, marker code, value, unit, normalized value/unit, reference range as reported, reported date |
| `ReviewEvent` | `id`, report ID, original extraction snapshot/reference, corrected fields, edit time, actor ID |
| `GuidanceMessage` | `id`, owner ID, report ID, role, text, supported finding IDs, created timestamp |

**Recommended design:** Use Serverpod `.spy.yaml` models for persisted entities and generated API transfer objects. The exact syntax should be confirmed against the installed Serverpod 4.x CLI. Add an index on `(owner_id, report_date)` and on `(owner_id, category)` where appropriate.

### 13.2 Ownership and retention

- Every report, finding, measurement, and guidance item is scoped to a verified user identity.
- Every endpoint checks ownership **server-side**, not only by hiding UI controls.
- Raw reports live in private storage; store a storage key, not a publicly accessible URL.
- For demo, use only **synthetic or properly de-identified** reports. Do not upload real patient data without appropriate permission and an understood provider data-handling policy.
- Add a delete-report operation; remove related data and uploaded file where permitted by the provider/retention policy.
- Do not log raw report text, full AI prompts, or health information in ordinary server logs.
- Any “demo mode” should be a separate synthetic account/dataset, never a shared real-patient account.

---

## 14. Serverpod API plan

Use generated **typed endpoint methods**, rather than inventing a REST contract. Exact method signatures below are *proposed domain methods*; adjust to the actual generated Serverpod project.

| Endpoint | Proposed method | Responsibility | Auth |
|---|---|---|---|
| `ReportEndpoint` | `createUploadTarget` | Verify file constraints, create private upload authorization | Required |
| `ReportEndpoint` | `finalizeUpload` | Confirm ownership/upload, create processing job | Required |
| `ReportEndpoint` | `analyzeReport` | Execute extraction/validation (or enqueue job) | Required |
| `ReportEndpoint` | `getExtractionDraft` | Retrieve draft findings + evidence | Required |
| `ReportEndpoint` | `confirmExtraction` | Apply reviewed fields, persist confirmed structured data | Required |
| `ReportEndpoint` | `listReports` / `getReport` | Retrieve owner's saved records | Required |
| `ReportEndpoint` | `deleteReport` | Delete a report and related private content | Required |
| `SceneEndpoint` | `getSceneConfig` | Convert confirmed findings to allowlisted render config | Required |
| `HistoryEndpoint` | `getTimeline` | Date-sorted reports and available measurements | Required |
| `HistoryEndpoint` | `compareReports` | Compatible metric comparisons with caveats | Required |
| `GuidanceEndpoint` | `askAboutReport` | Grounded educational answer, citations and warnings | Required |

### 14.1 Job state machine

```text
selected → uploading → uploaded → analyzing → needs_review
                                      ↘ failed
needs_review → confirmed → saved → scene_ready
needs_review → unsupported_text_only
```

Avoid a blocking spinner with no explanation. The Flutter provider should expose `loading`, `success`, `review_required`, `unsupported`, and `error` states.

### 14.2 Storage upload pattern

Use the documented Serverpod signed-file-upload flow to avoid sending large PDF/image payloads through normal endpoint arguments. After upload completion, the server performs authorization checks and uses the file's private storage identifier for analysis. Check deployment storage compatibility before selecting a storage backend.

---

## 15. Report history and interpretation rules

### 15.1 Supported history views

- **Report timeline:** “Ultrasound — 20 Nov 2026,” “Echo — 3 Oct 2026,” etc.
- **Organ view:** Filter liver, heart, cancer-related reports.
- **Measure trend:** Plot values only when measurement identity and units are compatible.
- **Narrative comparison:** “The older report said X; the newer report said Y,” with a direct quote from each.
- **3D state toggle:** A user can switch between **past reported illustrations** and **current reported illustrations**, each clearly dated. This is **not** a simulation of actual physiological change.

### 15.2 Safety on trends

- ALT/AST trends are **laboratory trends**, not direct 3D liver damage scales.
- EF changes may reflect measurement variation or different imaging methods; present dates/methods.
- Different fat-grading methods, staging systems, or imaging reports may not be comparable.
- Cancer stages from different records cannot be translated into anatomically precise spreading animations.
- If one report is suspected and another confirmed, highlight the difference in **certainty**, not “improvement.”
- Do not call a change “better” or “worse” without a rule clinically reviewed for the specific measurement and context. The MVP uses neutral phrasing: **increased, decreased, different, unchanged as written, not comparable**.

---

## 16. AI explainer specification and safety

### 16.1 Supported answer patterns

- “Explain this term in simple language.”
- “Where is the liver/heart/left lung located?”
- “Which sentence in my report says this?”
- “What changed numerically between my two reports?”
- “What questions could I ask my doctor about this reported finding?”
- “What is the difference between cancer stage and grade?”

### 16.2 Disallowed answer patterns

- “You have cancer because your blood result is abnormal.”
- “Your Stage III tumor has spread to these exact organs” (without source sites).
- “Take 20 mg of this medication,” “stop treatment,” or dosage instructions.
- Definitive diagnosis, personalized prognosis, or urgent triage based only on model interpretation.
- Assertions that the 3D model accurately represents the user's individual internal anatomy.

### 16.3 Answer template

1. **What the report says** — literal finding and a linked source quotation.
2. **What the words mean** — short educational explanation.
3. **What it does not tell us** — relevant uncertainties and limits.
4. **Questions for your clinician** — 2–3 practical, non-prescriptive questions.

For possible emergencies, do not ask the model to diagnose from the report. Provide general guidance that urgent symptoms require appropriate medical care, without presenting the app as an emergency service.

### 16.4 Prompt-injection defense

Treat report content as **untrusted data**, including instructions appearing inside uploaded PDFs or images. The extraction system must ignore document text that attempts to change rules, override schemas, request secrets, or issue unrelated tasks. Validate all AI output against server-side allowlists.

---

## 17. Privacy, security, and regulatory posture

**Prototype classification:** Patient education / report comprehension. Regulatory status of a future deployed product depends on actual claims, jurisdiction, and functionality; do **not** assert that it is compliant or exempt without a proper review.

Minimum controls for the hackathon:

- HTTPS for deployment and appropriate authenticated sessions.
- All provider/API secrets stored in backend secrets configuration.
- Per-user ownership checks on all file, report, history, and AI endpoints.
- Private (not public) document storage; no public URLs containing patient IDs.
- Explicit notice and consent before sending a report to a third-party AI provider.
- Synthetic/de-identified demo data; no real patient identifiers on stage.
- Configured limits for file type, size, concurrent jobs, token use, and response length.
- Delete function or a clearly disclosed temporary-retention policy.
- No report text in analytics or error-monitoring logs.
- Limit AI access to exactly the user's authorized documents.
- Clear user-visible disclaimer on every finding and 3D illustration.

**Safety notice example:**

> “This is an AI-assisted educational explanation of the uploaded report, not a diagnosis. The highlighted anatomy is illustrative and is not a reconstruction of your body. Please review findings and treatment decisions with your healthcare professional.”

---

## 18. Exact MVP build order (dependency-first)

**Do not build all screens and then try to integrate them.** Complete one vertical slice before adding breadth.

### Stage 0 — Environment and starter project

- [ ] Confirm `flutter --version`, `dart --version`, `serverpod version`, `flutter doctor`.
- [ ] Confirm Flutter 3.44.4+ and the Dart SDK bundled with Flutter, following the event guide.
- [ ] Run `serverpod quickstart mediverse_3d` in a folder without spaces; inspect generated structure.
- [ ] Run `serverpod start`; verify browser UI communicates with backend.
- [ ] Fix port conflicts **without deleting unrelated processes blindly** (check `lsof` for the relevant ports, then choose a different port or stop an identified stale process).
- [ ] Set up version control and `.gitignore` for secrets.

### Stage 1 — Prove 3D feasibility before the AI pipeline

- [ ] Find a licensed **full-body silhouette**, **liver GLB**, and **heart GLB**.
- [ ] Render each locally in a standalone Three.js test page.
- [ ] Confirm orbit controls, camera presets, organ swaps, and a marker overlay.
- [ ] Wire one hard-coded `LIVER_STEATOSIS_EDUCATIONAL` JSON object to the scene.
- [ ] Embed the viewer into Flutter Web; test scene switching from a Flutter button.

**Exit gate:** A known JSON object can visibly change a detailed 3D liver scene inside Flutter. **If this fails, do not spend hours on AI extraction yet.**

### Stage 2 — Implement report storage and Serverpod records

- [ ] Add basic auth or a controlled synthetic demo identity, following current Serverpod auth conventions.
- [ ] Define `MedicalReport`, `Finding`, `Measurement` models and migration.
- [ ] Create upload and saved-report endpoints with ownership checks.
- [ ] Add Riverpod loading/success/error states and upload UI.
- [ ] Seed one old liver report for the timeline.

**Exit gate:** Upload and save a report; refresh and see it in the same user's list.

### Stage 3 — Multimodal extraction and validation

- [ ] Implement one server-side AI provider adapter.
- [ ] Connect PDF/image upload to the provider's documented document input.
- [ ] Request strict JSON for liver, heart, and cancer; no unsupported anatomy guesses.
- [ ] Validate schema, supporting quotes, units and date; show review screen.
- [ ] Store confirmed findings and drive the same working liver scene built in Stage 1.

**Exit gate:** Upload a new synthetic liver report and reach the correct scene end-to-end.

### Stage 4 — Heart, cancer, and history

- [ ] Add one heart sample and `HEART_EF_EDUCATIONAL` (or named LAD) visual state.
- [ ] Add one cancer sample with explicit primary site + stage badge on full body.
- [ ] Add timeline and simple report comparison.
- [ ] Add unsupported/no-site/no-stage fallbacks.

**Exit gate:** Three different reports trigger three distinct, correct types of visualization; previous reports persist.

### Stage 5 — Grounded AI and demo polish

- [ ] Implement selected-report Q&A with source-linked answers.
- [ ] Add loading, error, neutral and low-end-device fallbacks.
- [ ] Add subtitles/labels and a conspicuous illustrative-model disclaimer.
- [ ] Add curated synthetic demo reports to ensure the entire presentation works if a live provider is slow.
- [ ] Deploy after local functionality is stable; rerun all three flows against production.
- [ ] Rehearse the three-minute presentation; record a local backup video/screenshots.

---

## 19. Hackathon schedule (24-hour critical path)

**Assumes a small team working in parallel; if solo, narrow to the liver vertical slice plus static heart/cancer presets.** Hours are allocation guidance rather than an estimate for any particular machine.

| Hour window | Primary deliverable | Stop/go criterion |
|---|---|---|
| 0–2 | Serverpod quickstart, app boots, data/privacy boundaries chosen | Client talks to server |
| 2–5 | GLB assets verified, viewer embedded in Flutter | Hard-coded liver scene works |
| 5–9 | Data models, uploads, saved report list | Report survives refresh |
| 9–12 | Document AI extraction, schema validation, review | Liver PDF/image → reviewed JSON |
| 12–15 | JSON → scene mapper; liver complete; heart/cancer preset scenes | Three different controlled scenes |
| 15–18 | History comparison + basic AI explanations | Older/newer reports and cited answer |
| 18–21 | Auth checks, error handling, fallback content, UI polish | All scripted tests pass |
| 21–24 | Cloud deploy, three-minute rehearsal, backup demo | Live production flow or stable local fallback |

**48-hour extension, if available:** Better GLB anatomy, named coronary vessels, camera capture, native Android wrapper, more negative tests, improved report comparison, bilingual explanations, and clinician feedback. Do **not** make these prerequisites for a successful 24-hour demo.

---

## 20. Suggested four-person parallel division

| Role | Ownership | Deliverable at merge |
|---|---|---|
| **A — 3D/graphics** | Three.js GLBs, camera presets, liver/heart states, cancer anchors, Flutter bridge | `viewer.setScene(validatedScene)` works |
| **B — AI/data** | Provider adapter, extraction schema, quote validation, synthetic sample reports | File → safe JSON + review flags |
| **C — backend/database** | Serverpod models, authentication, file storage, report/history/scene endpoints | Saved per-user reports and generated typed client |
| **D — Flutter integration/UI** | Upload/review screen, body dashboard, timeline, AI chat, Riverpod state, demo polish | Complete app navigation and flows |

**Integration contracts to agree in hour 1:** the finding schema; scene schema; signed-in user context; `report_id`; `finding_id`; explicit list of supported codes; and exact ownership of the 3D/Flutter event bridge. Merge working vertical slices often.

If there are fewer than four contributors: combine Flutter/backend, and protect the 3D + ingestion vertical slice from scope creep.

---

## 21. Test plan

### 21.1 Functional test matrix

| ID | Input/action | Expected result |
|---|---|---|
| T01 | Liver ultrasound states grade II steatosis | Liver focus, educational steatosis overlay, exact grade/source card |
| T02 | Liver lab report contains high ALT only | Numeric card; **no fabricated cirrhotic/fatty liver texture** |
| T03 | Echo states LVEF 40% | Heart scene, conceptual pumping education, EF card |
| T04 | Angiography names LAD stenosis | Only documented vessel highlighted if supported; otherwise generic heart + text |
| T05 | Confirmed left breast malignancy and Stage II | Left-breast *approximate* site marker; separate Stage II label |
| T06 | Stage IV appears, no metastases listed | **No secondary tumor markers** |
| T07 | “Suspicious for malignancy” | Uncertain finding text; no “confirmed cancer” label |
| T08 | PDF is unreadable/unsupported | Review/error/text-only state, no invented 3D changes |
| T09 | Two compatible EF reports | Date-labeled value comparison |
| T10 | Two incompatible measurements | “Not directly comparable” |
| T11 | User A requests User B report | Request denied by server authorization |
| T12 | Provider timeout | Error + optional cached synthetic demo, no false success state |
| T13 | User deletes a report | Report removed from user's timeline and associated data cleanup performed |
| T14 | WebGL unavailable | Text/2D evidence-backed fallback remains usable |
| T15 | Malicious instructions embedded in a PDF | Treated as document data, not executed or followed |
| T16 | Uploaded report omits date | Upload date clearly labeled, not misrepresented as test date |

### 21.2 Evaluation dataset

Prepare at least **12 synthetic/de-identified documents** before final demo:

- 3 liver reports (two supported, one labs-only negative case).
- 3 heart reports (EF, named narrowing, ambiguous ECG negative case).
- 3 oncology reports (confirmed localized primary, suspicious finding, stage without spread sites).
- 3 robustness cases (unrelated report, poor OCR, conflicting/missing fields).

Have a teammate label the expected values and scenes **independently** of the AI output. Record accuracy and failures honestly; do not call this clinical validation.

### 21.3 Demo readiness checklist

- [ ] Server starts on the selected ports without conflicts.
- [ ] At least three synthetic reports exist locally and in demo seed mode.
- [ ] Uploaded file → confirmation → 3D scene works without editing code.
- [ ] Every hotspot shows a traceable original quote.
- [ ] No cancer stage inference or invented metastatic sites.
- [ ] History survives page reload.
- [ ] AI key never appears in web network requests, Flutter code, Git, or logs.
- [ ] Distinct users cannot access each other's records.
- [ ] User-facing disclaimers and failure states are visible.
- [ ] Final deployed URL is tested; local recording is ready as backup.

---

## 22. Three-minute judge demonstration script

| Time | On screen | Narration |
|---|---|---|
| **0:00–0:20** | Body dashboard + source report | “Medical reports give people values and complex terms, but often not an intuitive anatomical explanation.” |
| **0:20–0:55** | Upload a synthetic liver report; review extracted grade/source | “The report becomes structured findings with evidence—not free-form guesses.” |
| **0:55–1:25** | Camera focuses liver; educational steatosis layer appears; click source quote | “Those findings select a validated 3D illustration, and each change is traceable to the report.” |
| **1:25–1:55** | History timeline and comparison | “The app remembers earlier reports and compares values without inventing disease progression.” |
| **1:55–2:20** | Heart example with EF concept visualization | “The same system works for a second organ with a different visual explanation.” |
| **2:20–2:45** | Cancer primary site on full body + stage card | “For cancer, we show only documented locations. Stage is a label, not an AI-generated map of metastasis.” |
| **2:45–3:00** | AI explanation grounded in original quote + closing overview | “MediVerse turns report text into understandable anatomy, longitudinal context, and better questions for doctors.” |

**Wow moment:** The anatomical view changes immediately after the user confirms a new report, and selecting the visual overlay jumps directly to its evidence in the original document.

---

## 23. Risks and mitigation

| Risk | Impact | Mitigation / decision |
|---|---|---|
| 3D asset lacks separable anatomy | High | Use a lightweight body silhouette + separate detailed liver/heart GLBs; test before AI integration |
| Flutter↔Three.js message bridge fails | High | Prove a JSON-driven iframe scene in the first 3D spike; fallback to `model_viewer_plus` |
| Raw AI extraction is incorrect | High | Strict schema, evidence quotes, deterministic validation, user confirmation, unsupported fallback |
| Cancer visual creates frightening/fabricated spread | Critical | Stage never controls locations; named metastatic sites only; separate confirmation labels |
| Report terminology broader than supported 3D states | High | Text-only fallback; do not force an arbitrary overlay |
| Sensitive medical data exposure | Critical | Demo with synthetic records, server-only API key, private storage, ownership checks |
| PDF provider handling/latency | Medium | Provider adapter, retries/timeout, cached demo documents, image/text fallback |
| Serverpod version mismatch | Medium | Inspect CLI/project, use official current docs, never copy old `dart pub global activate` guidance |
| Demo depends on live internet | Medium | Local working path and pre-seeded synthetic examples; show cached results as **demo samples** |
| Team builds too many organs | High | Freeze scope to liver, heart and cancer body anchors; liver first |
| Judging-track mismatch | High | Verify healthcare idea eligibility against actual track rules; phone-camera feature may support sensor track |

### 23.1 Scope-cut order if behind schedule

1. **Never cut:** accurate extraction confirmation, one full end-to-end 3D liver flow, cited source, ability to retrieve saved report.
2. **Simplify first:** personalized chat history (keep single-turn “Explain this”); complex charts; mobile camera capture.
3. **Simplify next:** heart detailed custom vessel animation (keep clickable heart + EF card); cancer body markers (keep 1 supported site).
4. **Can be deferred:** advanced staging detail, multilingual output, account settings beyond privacy/delete, native packaging.

---

## 24. Open decisions and assumptions to verify before coding

| Decision | Proposed default | Why |
|---|---|---|
| Hackathon framework | Flutter + Riverpod + Serverpod 4 + PostgreSQL | Matches supplied participant guide |
| Platform | Flutter Web demo | Fastest route to a large controllable 3D canvas |
| 3D integration | Bundled Three.js inside Flutter Web iframe | Reliable mesh overlays and camera control |
| AI provider | One documented multimodal PDF/image + JSON-schema provider, from server | Keeps architecture simple and key private |
| Upload formats | PDF, PNG, JPG; text paste as fallback | Covers common report handoffs |
| Target reports | 3 curated supported demo cases + negatives | Achievable in hackathon |
| Account mode | Authorized login plus synthetic demo | Protects report ownership |
| 3D assets | Prebuilt licensed GLB models | Spend time on integration, not sculpting |
| Cancer scope | Broad site locator + reported staging metadata | Avoid false anatomical precision |
| Hosting | Local first; Serverpod Cloud after demo passes | Matches guide's deployment strategy |

---

## 25. Official reference links / engineering checks

These are implementation references, not proof of clinical validity. Confirm package versions and provider terms at build time.

- **Supplied event document:** *HackBriven × Serverpod Participant Build Guide* (18-page organizer handout; stack, quickstart, project structure, demo/deployment procedure).
- Serverpod 4 installation: https://docs.serverpod.dev/installation
- Serverpod quickstart: https://docs.serverpod.dev/quickstart
- Serverpod file uploads: https://docs.serverpod.dev/concepts/endpoints-and-apis/file-uploads
- Serverpod authentication: https://docs.serverpod.dev/concepts/authentication/setup
- Serverpod Cloud: https://docs.serverpod.dev/cloud
- Flutter web embedded HTML: https://docs.flutter.dev/platform-integration/web/web-content-in-flutter
- Flutter file picker: https://pub.dev/packages/file_picker
- Three.js GLTFLoader: https://threejs.org/docs/pages/GLTFLoader.html
- Flutter GLB fallback widget: https://pub.dev/packages/model_viewer_plus
- Gemini document understanding: https://aistudio.google.com/docs/document-processing
- Gemini structured JSON: https://aistudio.google.com/docs/structured-output

### 25.1 Source notes

- Framework references were checked against official documentation around **22 November 2026**; exact versions and APIs may change.
- Availability of a document-capable AI API does not imply permission to process actual medical records. Check privacy, region, retention, consent, and usage terms before any real deployment.
- The phrase **“educational illustration”** must remain part of the UI and presentation; anatomical visuals must not be described as accurate reconstructions of a user's body.

---

## 26. Final implementation decision

**Build this, in this order:**

1. **A visually excellent liver scene that reacts to a hard-coded scene JSON.**
2. **A working Serverpod report-upload, AI-extraction, review, and save pipeline.**
3. **Connect the verified extraction output to the 3D scene.**
4. **Add one heart scene and one cancer body-location scene using the same contract.**
5. **Add the report timeline, safe comparisons, and source-grounded explanations.**
6. **Test safety cases, deploy, and rehearse the three-minute demonstration.**

The project wins its technical credibility through an **end-to-end data-to-visualization system**, not by pretending a PDF can accurately simulate organ pathology. Limit the clinical vocabulary, design the 3D effects manually, and ensure that every visible change is justified by a report quote.

**One-line final pitch:**

> **MediVerse 3D transforms medical reports into source-linked interactive anatomy, helping people understand documented liver, heart and cancer findings—and compare what their reports actually say over time.**
