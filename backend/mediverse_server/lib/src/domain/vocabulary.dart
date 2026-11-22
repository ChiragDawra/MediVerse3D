/// Allowlisted vocabulary shared by validation, scene mapping and comparison.
///
/// Anything outside these sets is treated as unsupported and rendered as
/// text only. Keep in sync with `contracts/scene.v1.json`.
library;

/// Scene IDs from the PRD (section 6.4) and TECH_STACK.md scene contract v1.
abstract final class SceneIds {
  static const bodyOverview = 'BODY_OVERVIEW';
  static const liverNeutral = 'LIVER_NEUTRAL';
  static const liverSteatosis = 'LIVER_STEATOSIS_EDUCATIONAL';
  static const liverNodular = 'LIVER_NODULAR_EDUCATIONAL';
  static const heartNeutral = 'HEART_NEUTRAL';
  static const heartEf = 'HEART_EF_EDUCATIONAL';
  static const heartLadStenosis = 'HEART_LAD_STENOSIS_EDUCATIONAL';
  static const cancerPrimary = 'CANCER_PRIMARY_SITE_MARKER';
  static const cancerSecondary = 'CANCER_REPORTED_SECONDARY_SITE_MARKER';
  static const unsupportedTextOnly = 'UNSUPPORTED_TEXT_ONLY';

  static const all = {
    bodyOverview,
    liverNeutral,
    liverSteatosis,
    liverNodular,
    heartNeutral,
    heartEf,
    heartLadStenosis,
    cancerPrimary,
    cancerSecondary,
    unsupportedTextOnly,
  };
}

const sceneSchemaVersion = '1.0';

const illustrativeDisclaimer =
    'Illustrative anatomy — not a patient-specific reconstruction.';

abstract final class Categories {
  static const liver = 'liver';
  static const heart = 'heart';
  static const cancer = 'cancer';
  static const unsupported = 'unsupported';
  static const all = {liver, heart, cancer, unsupported};
}

/// Supported finding codes and the units each may be reported in.
/// An empty unit set means the finding is categorical (no numeric value).
const findingCodeUnits = <String, Set<String>>{
  // Liver
  'hepatic_steatosis': {},
  'cirrhotic_morphology': {},
  'liver_lesion_indeterminate': {},
  'liver_span': {'cm', 'mm'},
  'alt_level': {'U/L'},
  'ast_level': {'U/L'},
  'alp_level': {'U/L'},
  'bilirubin_total': {'mg/dL'},
  'ldl_level': {'mg/dL'},
  // Heart
  'lvef': {'%'},
  'coronary_stenosis': {'%'},
  'cardiomegaly': {},
  'nonspecific_st_t_changes': {},
  // Cancer
  'cancer_primary_site': {},
  'cancer_metastatic_site': {},
  'cancer_suspected': {},
  // Fallback
  'unknown': {},
};

/// Finding codes that are laboratory values. They never produce structural
/// or disease-specific 3D changes.
const labOnlyFindingCodes = {
  'alt_level',
  'ast_level',
  'alp_level',
  'bilirubin_total',
  'ldl_level',
};

/// Named organ parts / anchors a finding may point at (viewer resolves them
/// to meshes or approximate regions). Anything else is dropped.
const organParts = {
  'liver',
  'LIV_RightLobe',
  'LIV_LeftLobe',
  'GALLBLADDER',
  'heart',
  'HRT_LV',
  'HRT_RV',
  'HRT_LA',
  'HRT_RA',
  'HRT_Septum',
  'COR_LAD',
  'COR_LCX',
  'COR_RCA',
  'left_lung',
  'right_lung',
  'left_breast',
  'right_breast',
  'colon_abdomen',
  'brain_head',
  'prostate_pelvis',
};

/// Default part when the extractor gives none.
String? defaultPartFor(String code, String? organ) {
  switch (code) {
    case 'hepatic_steatosis':
    case 'cirrhotic_morphology':
    case 'liver_lesion_indeterminate':
    case 'liver_span':
    case 'alt_level':
    case 'ast_level':
    case 'alp_level':
    case 'bilirubin_total':
      return 'liver';
    case 'lvef':
      return 'HRT_LV';
    case 'cardiomegaly':
    case 'nonspecific_st_t_changes':
    case 'ldl_level':
      return 'heart';
  }
  return organParts.contains(organ) ? organ : null;
}

/// Findings drawn as dots on the organ surface. Everything else (lab values,
/// measurements like EF or liver span, ECG wording) is shown in panels only.
const surfaceFindingCodes = {
  'hepatic_steatosis',
  'cirrhotic_morphology',
  'liver_lesion_indeterminate',
  'coronary_stenosis',
  'cardiomegaly',
};

const diagnosticStatuses = {
  'reported',
  'confirmed',
  'suspected',
  'indeterminate',
  'not_specified',
};

const reviewStatuses = {
  'draft',
  'confirmed',
  'edited',
  'unverified',
  'rejected',
};

/// Only these review statuses may activate a disease-specific overlay.
const activatingReviewStatuses = {'confirmed', 'edited'};

/// Imaging modalities that can document structural liver/heart findings.
const imagingMethods = {
  'ultrasound',
  'ct',
  'mri',
  'echocardiogram',
  'echo',
  'angiography',
  'coronary_angiography',
};

/// Approved cancer localization anchors (PRD 6.3 allowlist).
const cancerAnchors = {
  'left_breast',
  'right_breast',
  'left_lung',
  'right_lung',
  'liver',
  'colon_abdomen',
  'brain_head',
  'prostate_pelvis',
};

/// Reported organ words that map to a broad approved anchor (no laterality).
const anchorSynonyms = {
  'colon': 'colon_abdomen',
  'sigmoid colon': 'colon_abdomen',
  'rectum': 'colon_abdomen',
  'abdomen': 'colon_abdomen',
  'brain': 'brain_head',
  'head': 'brain_head',
  'prostate': 'prostate_pelvis',
  'pelvis': 'prostate_pelvis',
};

/// Anchors that require documented laterality.
const lateralAnchors = {
  'left_breast',
  'right_breast',
  'left_lung',
  'right_lung',
};

/// Normalizes a reported steatosis grade to I/II/III, or returns null.
String? normalizeGrade(String? raw) {
  if (raw == null) return null;
  final s = raw.trim().toUpperCase().replaceAll('GRADE', '').trim();
  const map = {
    '1': 'I',
    'I': 'I',
    '2': 'II',
    'II': 'II',
    '3': 'III',
    'III': 'III',
  };
  return map[s];
}

/// Converts a length to centimetres when the unit is cm/mm; else null.
double? toCentimetres(double? value, String? unit) {
  if (value == null || unit == null) return null;
  switch (unit) {
    case 'cm':
      return value;
    case 'mm':
      return value / 10.0;
  }
  return null;
}

/// Collapses whitespace and lowercases for verbatim-quote checks.
String normalizeForQuote(String s) =>
    s.toLowerCase().replaceAll(RegExp(r'\s+'), ' ').trim();
