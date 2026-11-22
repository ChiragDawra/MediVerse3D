import '../generated/protocol.dart';
import 'vocabulary.dart';

/// Deterministic mapping from reviewed findings to a scene contract v1.
///
/// Safety rules (PRD 6.x, TECH_STACK.md):
/// - Only reviewed (`confirmed`/`edited`) findings with an evidence quote count.
/// - ALT/AST alone never produce steatosis, nodular or damage scenes.
/// - EF alone never produces a coronary stenosis scene.
/// - Cancer stage alone never produces any location marker.
/// - AI-proposed scene keys are ignored.
class SceneMapper {
  const SceneMapper();

  SceneContract map({
    required MedicalReport report,
    required List<MedicalFinding> findings,
  }) {
    final reviewed = findings
        .where(
          (f) =>
              activatingReviewStatuses.contains(f.reviewStatus) &&
              f.evidenceQuote.trim().isNotEmpty,
        )
        .toList();
    final pendingCount = findings
        .where((f) => f.reviewStatus == 'draft')
        .length;

    final warnings = <String>[];
    if (pendingCount > 0) {
      warnings.add(
        '$pendingCount finding(s) awaiting review are not shown in 3D.',
      );
    }

    SceneContract build(
      String sceneId, {
      String? organ,
      Map<String, String> parameters = const {},
      List<MedicalFinding> evidence = const [],
      List<String> labels = const [],
      List<String> extraWarnings = const [],
    }) {
      assert(SceneIds.all.contains(sceneId));
      return SceneContract(
        version: sceneSchemaVersion,
        patientId: 'patient-${report.patientId}',
        reportId: 'report-${report.id}',
        organ: organ,
        sceneId: sceneId,
        parameters: parameters,
        evidenceFindingIds: [
          for (final f in evidence) 'finding-${f.id ?? f.findingKey}',
        ],
        illustrative: true,
        labels: labels,
        warnings: [...warnings, ...extraWarnings],
        disclaimer: illustrativeDisclaimer,
        reportDate: report.reportDate,
        reportDateStatus: report.reportDateStatus,
      );
    }

    if (findings.isNotEmpty &&
        findings.every((f) => f.findingCode == 'unknown')) {
      return build(
        SceneIds.unsupportedTextOnly,
        extraWarnings: ['Text explanation only — no supported 3D state.'],
      );
    }

    if (reviewed.isEmpty) {
      return build(
        SceneIds.bodyOverview,
        extraWarnings: [
          'No reviewed findings yet; showing neutral body overview.',
        ],
      );
    }

    bool isImaging(MedicalFinding f) {
      final m = (f.method ?? report.reportType).toLowerCase();
      return imagingMethods.contains(m);
    }

    Iterable<MedicalFinding> code(String c) =>
        reviewed.where((f) => f.findingCode == c);

    // 1. Cancer: confirmed primary site with an approved anchor.
    final primaries = code('cancer_primary_site').where(
      (f) =>
          (f.diagnosticStatus == 'confirmed' ||
              f.diagnosticStatus == 'reported') &&
          _anchorFor(f) != null,
    );
    if (primaries.isNotEmpty) {
      final p = primaries.first;
      final anchor = _anchorFor(p)!;
      final secondaries = code(
        'cancer_metastatic_site',
      ).where((f) => _anchorFor(f) != null).toList();
      final labels = <String>[
        'Illustrative location: ${anchor.replaceAll('_', ' ')}',
      ];
      final params = <String, String>{'anchor': anchor};
      if (p.reportedStage != null) {
        params['reportedStage'] = p.reportedStage!;
        labels.add('Stage ${p.reportedStage}, as reported${_onDate(report)}');
      }
      if (p.reportedGrade != null) {
        params['reportedGrade'] = p.reportedGrade!;
        labels.add('Grade ${p.reportedGrade} (pathology grade, not stage)');
      }
      if (secondaries.isNotEmpty) {
        params['secondaryAnchors'] = secondaries
            .map((f) => _anchorFor(f)!)
            .join(',');
      }
      return build(
        SceneIds.cancerPrimary,
        organ: anchor,
        parameters: params,
        evidence: [p, ...secondaries],
        labels: labels,
      );
    }
    final cancerFindings = reviewed.where(
      (f) => f.category == Categories.cancer,
    );
    final suspected = cancerFindings.where(
      (f) =>
          f.findingCode == 'cancer_suspected' ||
          f.diagnosticStatus == 'suspected' ||
          f.diagnosticStatus == 'indeterminate',
    );
    if (suspected.isNotEmpty) {
      // PRD 6.3: uncertainty card, never a confirmed-cancer marker.
      return build(
        SceneIds.unsupportedTextOnly,
        evidence: suspected.toList(),
        labels: [
          for (final f in suspected)
            'Suspected finding${f.siteDescription != null ? ' (${f.siteDescription})' : ''}: '
                'not a confirmed cancer diagnosis, as reported${_onDate(report)}',
        ],
        extraWarnings: [
          'Uncertain finding: no cancer marker is shown. Ask the clinician what follow-up is planned.',
        ],
      );
    }
    if (cancerFindings.isNotEmpty) {
      // Stage or diagnosis without an approved, documented site: no marker.
      return build(
        SceneIds.unsupportedTextOnly,
        evidence: cancerFindings.toList(),
        labels: [
          for (final f in cancerFindings)
            if (f.reportedStage != null)
              'Stage ${f.reportedStage}, as reported${_onDate(report)}',
        ],
        extraWarnings: [
          'No documented, approved body location; no position marker is shown. '
              'Stage is a classification, not a map of the body.',
        ],
      );
    }

    // 2. Heart: LAD stenosis only from an explicitly named LAD finding.
    final lad = code('coronary_stenosis').where((f) {
      final site = '${f.siteDescription ?? ''} ${f.measurementName ?? ''}'
          .toLowerCase();
      return site.contains('lad') || site.contains('left anterior descending');
    });
    if (lad.isNotEmpty) {
      final f = lad.first;
      return build(
        SceneIds.heartLadStenosis,
        organ: 'heart',
        parameters: {
          'vessel': 'LAD',
          if (f.valueNumeric != null && f.unit == '%')
            'reportedStenosisPercent': _fmt(f.valueNumeric!),
        },
        evidence: [f],
        labels: [
          if (f.valueNumeric != null)
            'Reported LAD stenosis: ${_fmt(f.valueNumeric!)}%',
          'Cross-section is a conceptual illustration.',
        ],
      );
    }

    // 3. Heart: reported ejection fraction.
    final ef = code(
      'lvef',
    ).where((f) => f.valueNumeric != null && f.unit == '%');
    if (ef.isNotEmpty) {
      final f = ef.first;
      return build(
        SceneIds.heartEf,
        organ: 'heart',
        parameters: {'reportedEfPercent': _fmt(f.valueNumeric!)},
        evidence: [f],
        labels: [
          'Reported LVEF: ${_fmt(f.valueNumeric!)}%',
          'Conceptual pumping animation; not actual patient motion.',
        ],
      );
    }

    // 4. Liver: nodular morphology only when explicitly reported on imaging.
    final nodular = code('cirrhotic_morphology').where(
      (f) => isImaging(f) && f.diagnosticStatus != 'suspected',
    );
    if (nodular.isNotEmpty) {
      return build(
        SceneIds.liverNodular,
        organ: 'liver',
        evidence: nodular.toList(),
        labels: ['Nodular contour, as reported on imaging'],
      );
    }

    // 5. Liver: steatosis only from an imaging report, never from labs.
    final steatosis = code('hepatic_steatosis').where(isImaging);
    final confirmedSteatosis = steatosis.where(
      (f) =>
          f.diagnosticStatus == 'reported' || f.diagnosticStatus == 'confirmed',
    );
    final liverExtras = reviewed
        .where(
          (f) =>
              f.category == Categories.liver &&
              f.findingCode != 'hepatic_steatosis',
        )
        .toList();
    if (confirmedSteatosis.isNotEmpty) {
      final f = confirmedSteatosis.first;
      return build(
        SceneIds.liverSteatosis,
        organ: 'liver',
        parameters: {
          if (f.reportedGrade != null) 'reportedGrade': f.reportedGrade!,
        },
        evidence: [f, ...liverExtras],
        labels: [
          f.reportedGrade != null
              ? 'Reported grade: ${f.reportedGrade} (as written on the report)'
              : 'Fatty infiltration reported; no grade stated',
          ..._measurementLabels(liverExtras),
          'Texture overlay is illustrative; it does not show fat percentage.',
        ],
      );
    }

    // 6. Any other liver finding (labs, span, suspected steatosis, lesion):
    // highlight the related organ only, with no structural change.
    final liverAny = reviewed
        .where((f) => f.category == Categories.liver)
        .toList();
    if (liverAny.isNotEmpty) {
      final onlyLabs = liverAny.every(
        (f) => labOnlyFindingCodes.contains(f.findingCode),
      );
      return build(
        SceneIds.liverNeutral,
        organ: 'liver',
        parameters: {'highlight': 'related_organ'},
        evidence: liverAny,
        labels: _measurementLabels(liverAny),
        extraWarnings: [
          if (onlyLabs)
            'Liver enzymes are laboratory values; no structural liver change is depicted.',
          if (steatosis.isNotEmpty && confirmedSteatosis.isEmpty)
            'Steatosis is not confirmed in this report; no fat overlay is shown.',
          if (code('hepatic_steatosis').isNotEmpty && steatosis.isEmpty)
            'Steatosis mentioned without an imaging source; no fat overlay is shown.',
          if (code('liver_lesion_indeterminate').isNotEmpty)
            'Lesion location is not depicted; it is shown as an unlocalized finding card.',
        ],
      );
    }

    final heartAny = reviewed
        .where((f) => f.category == Categories.heart)
        .toList();
    if (heartAny.isNotEmpty) {
      return build(
        SceneIds.heartNeutral,
        organ: 'heart',
        evidence: heartAny,
        labels: _measurementLabels(heartAny),
        extraWarnings: [
          if (code('coronary_stenosis').isNotEmpty)
            'Stenosis reported without a named LAD vessel; no vessel narrowing is shown.',
          if (heartAny.every(
            (f) => labOnlyFindingCodes.contains(f.findingCode),
          ))
            'Cholesterol is a laboratory value; no change to the heart is depicted.',
        ],
      );
    }

    return build(
      SceneIds.unsupportedTextOnly,
      evidence: reviewed,
      extraWarnings: ['No supported 3D depiction for these findings.'],
    );
  }

  /// Resolves the approved anchor, requiring laterality where needed.
  String? _anchorFor(MedicalFinding f) {
    final organ = (f.organ ?? '').toLowerCase();
    final lat = (f.laterality ?? '').toLowerCase();
    String? anchor;
    if (organ == 'breast' || organ == 'lung') {
      if (lat == 'left' || lat == 'right') anchor = '${lat}_$organ';
    } else if (cancerAnchors.contains(organ)) {
      anchor = organ;
    } else if (anchorSynonyms.containsKey(organ)) {
      anchor = anchorSynonyms[organ];
    }
    if (anchor == null || !cancerAnchors.contains(anchor)) return null;
    if (lateralAnchors.contains(anchor) && lat != 'left' && lat != 'right') {
      return null;
    }
    return anchor;
  }

  List<String> _measurementLabels(List<MedicalFinding> fs) => [
    for (final f in fs)
      if (f.valueNumeric != null)
        '${f.measurementName ?? f.findingCode}: ${_fmt(f.valueNumeric!)}${f.unit == null ? '' : ' ${f.unit}'} (as reported)',
  ];

  String _onDate(MedicalReport r) => r.reportDate == null
      ? ''
      : ' on ${r.reportDate!.toIso8601String().substring(0, 10)}';

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();
}
