# Scene contracts — 3D viewer integration guide

The Serverpod backend decides **what** to show; the 3D viewer decides **how** to draw it from a small allowlist. The viewer never receives free-form AI text as instructions.

- v1 (one report → one scene): [`scene.v1.json`](scene.v1.json) (JSON Schema 2020-12), examples in [`examples/`](examples/)
- v2 (all reviewed reports as layers): built by `body.getBodyState` on the server and serialized for the iframe by `viewerStateJson()` in `backend/mediverse_flutter/lib/ui/state.dart`
- Server source of truth: `backend/mediverse_server/lib/src/domain/vocabulary.dart` (allowlists), `scene_mapper.dart` (mapping rules), `services/body_state_service.dart` (layers)
- Viewer: `backend/mediverse_flutter/web/anatomy/viewer.js`; host widget: `lib/ui/anatomy_host_web.dart` (one persistent iframe)

## Message bridge v2 (implemented)

Same-origin `window.postMessage` with JSON strings, origin and source checked on both sides (never `*`).

Flutter → viewer

```json
{ "type": "MEDIVERSE_STATE", "version": "2.0", "state": {
  "mode": "body | heart | liver",
  "filters": { "showCurrent": true, "showPast": true, "labels": true, "xray": true, "compare": false, "systems": { "digestive": true } },
  "focusFindingId": 31,
  "disclaimer": "Illustrative anatomy — not a patient-specific reconstruction.",
  "layers": [ { "role": "current | past", "ageIndex": 0, "reportType": "ultrasound", "sceneId": "LIVER_STEATOSIS_EDUCATIONAL",
                "parameters": { "reportedGrade": "II" }, "labels": [], "warnings": [],
                "markers": [ { "findingId": 31, "kind": "surface | anchor", "organPart": "liver", "anchor": null,
                               "diagnosticStatus": "reported", "label": "Grade II fatty infiltration" } ] } ] } }
```

Layers are oldest → newest; the timeline cutoff drops later layers and the last remaining one becomes `current`. No patient/report identifiers, dates or quotes are sent.

Viewer → Flutter: `VIEWER_READY` (Flutter re-sends state), `HOTSPOT_SELECTED {findingId}` (Flutter opens the quote), `VIEWER_UNAVAILABLE {reason}` (`webgl_unavailable`, `asset_missing`).

## Viewer rules (must)

1. Accept only allowlisted `sceneId` values; ignore unknown `parameters` keys. Parameters are labels or preset selectors, never code, coordinates or scale factors.
2. Always show the disclaimer near disease views.
3. `reportedStage` and `reportedEfPercent` are text badges. `reportedGrade` (steatosis, imaging only) selects one of three preset texture extents (I patchy, II extensive, III diffuse) and is always labelled "illustrative, not a fat measurement"; it never changes the organ's shape.
4. The liver's look follows the latest liver **imaging** layer; lab panels (`reportType: lab_panel`, `LIVER_NEUTRAL`) never change it.
5. `HEART_LAD_STENOSIS_EDUCATIONAL` highlights the LAD (per-vertex mask on the coronary mesh) plus the conceptual cross-section.
6. Cancer markers use broad approved anchors only. Stage never adds markers.
7. Colour = when reported (teal current, slate past, amber suspected/uncertain), never severity.

## Scene → asset mapping

Body: 3DBlend `astronaut_digital_twin.glb` (`web/anatomy/assets/`). Detailed organs: `web/anatomy/organs/` built by `tool/blender/build_organs.py`; the viewer swaps the refined geometry and baked materials into the body's own `ORG_Liver`, `ORG_Gallbladder` and `ORG_Heart_*` / `VESSEL_Coronary*` nodes, so every node-based rule keeps working. If the organ assets are missing, the body's own organs are used.

| sceneId | Rendering |
|---|---|
| `BODY_OVERVIEW` | see-through body; heart + liver always visible inside |
| `LIVER_NEUTRAL` | liver, neutral glossy texture |
| `LIVER_STEATOSIS_EDUCATIONAL` | `liver_steatosis_g1` / `_g2` / `liver_steatosis` texture set by reported grade (unspecified → II) |
| `LIVER_NODULAR_EDUCATIONAL` | `liver_nodular` texture set |
| `HEART_NEUTRAL` | heart chambers (myocardium + epicardial fat), coronary arteries, cardiac veins; Heart mode swaps the lung vessel trees for trimmed `HV_*` great vessels |
| `HEART_EF_EDUCATIONAL` | loop `Heart_Contract` morph (conceptual) + LVEF badge |
| `HEART_LAD_STENOSIS_EDUCATIONAL` | LAD highlighted via `_LAD` mask + `HV_LAD_Lesion` plaque collar (Heart mode, tinted by report time), cross-section inset |
| `CANCER_PRIMARY_SITE_MARKER` / `CANCER_REPORTED_SECONDARY_SITE_MARKER` | marker at broad anchors, anchor organ revealed |
| `UNSUPPORTED_TEXT_ONLY` | neutral body, text card |

Liver lobes for `LIV_RightLobe` / `LIV_LeftLobe` markers split at the falciform groove (x = 0, body midline).
