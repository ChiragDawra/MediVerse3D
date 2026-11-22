import '../domain/vocabulary.dart';
import '../generated/protocol.dart';

/// Deterministic, report-grounded explainer (PRD F4 / 16.3).
///
/// It only restates reviewed findings with their quotes, adds fixed
/// plain-language glossary text per allowlisted finding code, and refuses
/// diagnosis, treatment, dosage, prognosis and triage questions. It never
/// generates new medical claims, so it is safe to run without an AI provider.
class ExplainerService {
  const ExplainerService();

  static const adapterName = 'template-v1';

  static const disclaimer =
      'This is an educational explanation of the uploaded report, not a diagnosis. '
      'The highlighted anatomy is illustrative and is not a reconstruction of your body. '
      'Please review findings and treatment decisions with your healthcare professional.';

  static final _boundaries = <(RegExp, String)>[
    (
      RegExp(
        r"(chest pain|can'?t breathe|cannot breathe|emergency|urgent|go to (the )?(er|hospital)|call 911|ambulance)",
      ),
      'MediVerse cannot assess emergencies. If you have urgent symptoms, contact local emergency services or a clinician now.',
    ),
    (
      RegExp(
        r'\b(dose|dosage|mg\b|medication|medicine|drug|pill|prescri\w*|treat(ment)?s?\b|should i (take|stop|start)|cure|surgery|chemo\w*)',
      ),
      'MediVerse does not give treatment, medication or dosage advice. Please discuss treatment options with your clinician.',
    ),
    (
      RegExp(
        r'(prognosis|survival|life expectancy|how long (do|will|have) i|will i die|am i dying|chance of (survival|dying|recovery))',
      ),
      'MediVerse cannot estimate prognosis or survival. Your care team can discuss what this means for you.',
    ),
    (
      RegExp(
        r'\b(do i have|have i got|am i|is (this|it)|diagnose)\b.*\b(cancer|heart attack|cirrhosis|serious|dangerous|fatal|sick|ill)\b',
      ),
      'MediVerse cannot diagnose. It can only explain what the report itself states. Your clinician can tell you what it means for you.',
    ),
  ];

  static const _topics = <String, List<String>>{
    'hepatic_steatosis': [
      'fat',
      'steatosis',
      'infiltration',
      'grade',
      'echogenic',
    ],
    'liver_span': ['span', 'size', 'measure', 'cm', 'big', 'enlarged'],
    'alt_level': ['alt', 'enzyme', 'u/l', 'lab', 'blood'],
    'ast_level': ['ast', 'enzyme', 'u/l', 'lab', 'blood'],
    'lvef': ['ef', 'ejection', 'pump', 'lvef', 'percent'],
    'coronary_stenosis': [
      'lad',
      'stenosis',
      'narrow',
      'artery',
      'vessel',
      'blockage',
    ],
    'cardiomegaly': ['enlarged', 'cardiomegaly', 'big'],
    'nonspecific_st_t_changes': ['ecg', 'ekg', 'st-t', 'st t', 'wave'],
    'cancer_primary_site': [
      'cancer',
      'carcinoma',
      'tumor',
      'tumour',
      'stage',
      'grade',
      'malignan',
    ],
    'cancer_metastatic_site': ['metasta', 'spread', 'secondary'],
    'alp_level': ['alp', 'phosphatase', 'enzyme', 'lab'],
    'bilirubin_total': ['bilirubin', 'lab'],
    'ldl_level': ['ldl', 'cholesterol', 'lipid', 'lab'],
    'cancer_suspected': [
      'suspicious',
      'suspected',
      'nodule',
      'malignan',
      'cancer',
    ],
    'cirrhotic_morphology': ['cirrhosis', 'nodular', 'scar'],
    'liver_lesion_indeterminate': ['lesion', 'spot', 'mass', 'indeterminate'],
  };

  static const _glossary = <String, (String, String, List<String>)>{
    'alp_level': (
      'ALP (alkaline phosphatase) is an enzyme measured in blood, found in the liver, bile ducts and bone.',
      'An ALP value alone does not show what the liver looks like or why it is high or low.',
      ['What could explain this ALP value?'],
    ),
    'bilirubin_total': (
      'Bilirubin is a yellow pigment from the normal breakdown of red blood cells, processed by the liver.',
      'A bilirubin value alone does not identify a cause and does not show the liver\'s structure.',
      ['Is this bilirubin value expected for me?'],
    ),
    'ldl_level': (
      'LDL cholesterol is a blood fat measurement often discussed when looking at heart and blood-vessel health.',
      'Cholesterol is a laboratory value. It does not show the inside of your arteries, so the 3D heart does not change.',
      [
        'What does this LDL value mean for me?',
        'When should my cholesterol be checked again?',
      ],
    ),
    'hepatic_steatosis': (
      'Fatty infiltration (steatosis) means the report describes extra fat within liver tissue. On ultrasound, grade I–III is the radiologist\'s descriptive scale for how the liver looks.',
      'It does not give an exact fat percentage, the cause, or whether there is liver scarring. A grade from a different method may not be comparable.',
      [
        'What might be causing the fatty change described in my report?',
        'Is any follow-up imaging or blood test recommended?',
      ],
    ),
    'liver_span': (
      'Liver span is the measured length of the liver on imaging, in centimetres.',
      'A single measurement does not establish a disease; expected ranges depend on body size and how it was measured.',
      ['Is this liver measurement within the expected range for me?'],
    ),
    'alt_level': (
      'ALT is a liver enzyme measured in blood. A value above the lab\'s reference range is flagged as high.',
      'Enzyme levels alone do not show the liver\'s structure, fat grade or scarring, so the 3D view shows no structural change.',
      [
        'What could explain these enzyme values?',
        'Should these blood tests be repeated, and when?',
      ],
    ),
    'ast_level': (
      'AST is an enzyme measured in blood, found in the liver and other tissues. A value above the reference range is flagged as high.',
      'AST alone does not show what the liver looks like or why the value is high.',
      ['What could explain this AST value?'],
    ),
    'lvef': (
      'Left ventricular ejection fraction (LVEF) is the percentage of blood the heart\'s main pumping chamber pushes out with each beat.',
      'EF alone does not show whether coronary arteries are narrowed. The pumping animation is conceptual, not your heart\'s motion. Different methods can give different values.',
      [
        'What does this EF value mean for me, and how was it measured?',
        'Will my EF be measured again?',
      ],
    ),
    'coronary_stenosis': (
      'Stenosis means narrowing of an artery. The percentage describes how much of the vessel\'s width appears narrowed at that spot.',
      'The cross-section in the app is a conceptual drawing, not your artery. The finding alone does not say whether a heart attack has happened.',
      ['What does this narrowing mean for me, and what follow-up is planned?'],
    ),
    'cardiomegaly': (
      'Cardiomegaly means the heart looks larger than expected on the test.',
      'The report term does not by itself explain the cause; the app does not scale the 3D heart to your size.',
      ['What could explain the enlarged appearance?'],
    ),
    'nonspecific_st_t_changes': (
      'Non-specific ST-T changes are ECG wave patterns that are not specific to any single condition.',
      'They do not diagnose a heart attack or a blocked vessel.',
      ['Do these ECG changes need any further testing?'],
    ),
    'cancer_primary_site': (
      'The report states a confirmed cancer at the named site. Stage is a formal classification of how far a cancer extends; grade describes how abnormal the cells look under the microscope. They are different things.',
      'Stage is not a map: the app marks only the location the report names, at an approximate position. The report does not, on its own, give a prognosis.',
      [
        'What does this stage mean in my situation?',
        'What next steps does my care team recommend?',
      ],
    ),
    'cancer_metastatic_site': (
      'The report names this site as metastatic, meaning cancer found at a location away from where it started.',
      'Only sites named in the report are shown; the app does not infer any others.',
      ['How does this finding change the plan my care team is discussing?'],
    ),
    'cancer_suspected': (
      '"Suspicious for malignancy" means the finding has features that need further testing. It is not a confirmed cancer diagnosis.',
      'It does not establish that cancer is present, so the app shows no cancer marker.',
      ['Which test will confirm or rule this out, and when?'],
    ),
    'cirrhotic_morphology': (
      'A nodular liver contour is an imaging description that radiologists associate with long-term scarring (cirrhosis).',
      'An imaging description alone does not show how well the liver works.',
      ['What does this imaging description mean for me?'],
    ),
    'liver_lesion_indeterminate': (
      'An indeterminate liver lesion is a spot the report could not characterize from this test.',
      'It does not say whether the lesion is harmful; the app does not show its position.',
      ['What test would characterize this lesion?'],
    ),
  };

  GuidanceAnswer answer({
    required MedicalReport report,
    required List<MedicalFinding> findings,
    required String question,
    List<ComparisonItem> history = const [],
    String? previousReportDate,
  }) {
    final q = question.toLowerCase().trim();
    GuidanceAnswer empty({
      required bool refused,
      String? boundary,
      List<String> says = const [],
    }) => GuidanceAnswer(
      reportId: report.id!,
      question: question,
      refused: refused,
      boundary: boundary,
      whatReportSays: says,
      whatItMeans: const [],
      whatItDoesNotTell: const [],
      questionsForClinician: const [],
      citations: const [],
      adapter: adapterName,
      disclaimer: disclaimer,
    );

    for (final (pattern, text) in _boundaries) {
      if (pattern.hasMatch(q)) return empty(refused: true, boundary: text);
    }

    final reviewed = findings
        .where(
          (f) =>
              activatingReviewStatuses.contains(f.reviewStatus) &&
              f.evidenceQuote.trim().isNotEmpty,
        )
        .toList();
    if (reviewed.isEmpty) {
      return empty(
        refused: false,
        says: [
          'This report has no reviewed findings yet. Review and confirm the extracted findings first; '
              'the explainer only uses information you have checked.',
        ],
      );
    }

    var selected = reviewed.where((f) {
      final words = _topics[f.findingCode] ?? const <String>[];
      return words.any(q.contains);
    }).toList();
    if (selected.isEmpty) selected = reviewed;

    final says = <String>[];
    final means = <String>[];
    final notTell = <String>[];
    final questions = <String>[];
    final citations = <GuidanceCitation>[];
    final date = report.reportDate == null
        ? 'no report date stated'
        : 'report dated ${report.reportDate!.toIso8601String().substring(0, 10)}';

    for (final f in selected) {
      final value = [
        if (f.reportedGrade != null) 'grade ${f.reportedGrade}',
        if (f.reportedStage != null) 'stage ${f.reportedStage}',
        if (f.valueNumeric != null)
          '${_fmt(f.valueNumeric!)}${f.unit == null ? '' : ' ${f.unit}'}',
        if (f.referenceRange != null) 'reference ${f.referenceRange}',
      ].join(', ');
      says.add(
        '${f.findingKey}: “${f.evidenceQuote}”'
        '${value.isEmpty ? '' : ' ($value)'} — $date'
        '${f.reviewStatus == 'edited' ? ' — edited by you during review' : ''}.',
      );
      citations.add(
        GuidanceCitation(
          findingKey: f.findingKey,
          findingId: f.id,
          quote: f.evidenceQuote,
          page: f.evidencePage,
        ),
      );
      final g = _glossary[f.findingCode];
      if (g != null) {
        if (!means.contains(g.$1)) means.add(g.$1);
        if (!notTell.contains(g.$2)) notTell.add(g.$2);
        for (final cq in g.$3) {
          if (!questions.contains(cq)) questions.add(cq);
        }
      } else {
        means.add(
          'This finding is outside what MediVerse can explain; ask your clinician about it.',
        );
      }
    }

    if (q.contains('stage') && q.contains('grade')) {
      const s =
          'Stage and grade are different: stage summarizes how far a cancer extends using a formal system; grade describes how abnormal cells look under a microscope.';
      if (!means.contains(s)) means.insert(0, s);
    }

    final asksChange = RegExp(
      r'(change|compare|previous|earlier|before|trend|increase|decrease|differ)',
    ).hasMatch(q);
    if (asksChange) {
      if (history.isEmpty) {
        says.add(
          'No earlier reviewed report of the same type is available to compare.',
        );
      } else {
        for (final i in history) {
          says.add(
            'Compared with the report of ${previousReportDate ?? 'an earlier date'}: '
            '${i.label} ${i.olderValue ?? '—'} → ${i.newerValue ?? '—'} '
            '(${i.status.replaceAll('_', ' ')}). ${i.note}',
          );
        }
        notTell.add(
          'A difference between two reports is not by itself a clinical judgement of improvement or worsening.',
        );
      }
    }

    return GuidanceAnswer(
      reportId: report.id!,
      question: question,
      refused: false,
      whatReportSays: says,
      whatItMeans: means,
      whatItDoesNotTell: notTell,
      questionsForClinician: questions.take(3).toList(),
      citations: citations,
      adapter: adapterName,
      disclaimer: disclaimer,
    );
  }

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();
}
