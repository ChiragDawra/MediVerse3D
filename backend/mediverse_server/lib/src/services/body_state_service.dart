import 'package:serverpod/serverpod.dart';

import '../domain/scene_mapper.dart';
import '../domain/vocabulary.dart';
import '../generated/protocol.dart';

/// Builds the layered body state (scene contract v2) and organ trends from a
/// patient's reviewed reports. Pure derivations of confirmed findings: no
/// scores, no inferred severity.
class BodyStateService {
  const BodyStateService();

  static const _mapper = SceneMapper();

  static DateTime _when(MedicalReport r) => r.reportDate ?? r.uploadedAt;

  Future<(List<MedicalReport>, Map<int, List<MedicalFinding>>, int)> _load(
    Session s,
    Patient p,
  ) async {
    final reports = await MedicalReport.db.find(
      s,
      where: (t) => t.patientId.equals(p.id!) & t.ownerId.equals(p.ownerId),
    );
    final ready =
        reports.where((r) => r.processingStatus == 'scene_ready').toList()
          ..sort((a, b) => _when(a).compareTo(_when(b)));
    final pending = reports
        .where((r) => r.processingStatus == 'needs_review')
        .length;
    final byReport = <int, List<MedicalFinding>>{};
    if (ready.isNotEmpty) {
      for (final f in await MedicalFinding.db.find(
        s,
        where: (t) => t.reportId.inSet({for (final r in ready) r.id!}),
        orderBy: (t) => t.id,
      )) {
        byReport.putIfAbsent(f.reportId, () => []).add(f);
      }
    }
    return (ready, byReport, pending);
  }

  Future<BodyState> bodyState(Session s, Patient p) async {
    final (ready, byReport, pending) = await _load(s, p);
    final layers = <SceneLayer>[];
    for (var i = 0; i < ready.length; i++) {
      final r = ready[i];
      final fs = byReport[r.id] ?? const <MedicalFinding>[];
      final scene = _mapper.map(report: r, findings: fs);
      final evidence = {
        for (final ref in scene.evidenceFindingIds)
          int.tryParse(ref.replaceFirst('finding-', '')),
      };
      final ageIndex = ready.length - 1 - i;
      layers.add(
        SceneLayer(
          reportId: r.id!,
          reportDate: r.reportDate,
          reportDateStatus: r.reportDateStatus,
          reportType: r.reportType,
          title: r.title,
          role: ageIndex == 0 ? 'current' : 'past',
          ageIndex: ageIndex,
          sceneId: scene.sceneId,
          organ: scene.organ,
          parameters: scene.parameters,
          labels: scene.labels,
          warnings: scene.warnings,
          markers: [
            for (final f in fs)
              if (evidence.contains(f.id) && f.findingCode != 'unknown')
                _marker(f, scene),
          ],
        ),
      );
    }
    return BodyState(
      patientId: p.id!,
      layers: layers,
      pendingReviewCount: pending,
      disclaimer: illustrativeDisclaimer,
    );
  }

  SceneMarker _marker(MedicalFinding f, SceneContract scene) {
    String kind = 'info';
    String? anchor;
    if (f.category == Categories.cancer) {
      final a = f.findingCode == 'cancer_primary_site'
          ? scene.parameters['anchor']
          : (cancerAnchors.contains(f.organPart) ? f.organPart : null);
      if (a != null) {
        kind = 'anchor';
        anchor = a;
      }
    } else if (surfaceFindingCodes.contains(f.findingCode)) {
      kind = 'surface';
    }
    return SceneMarker(
      findingId: f.id!,
      findingKey: f.findingKey,
      findingCode: f.findingCode,
      label: labelFor(f),
      organPart: f.organPart,
      anchor: anchor,
      kind: kind,
      diagnosticStatus: f.diagnosticStatus,
      quote: f.evidenceQuote,
    );
  }

  static String _fmt(double v) =>
      v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toStringAsFixed(1);

  /// Short display label, always "as reported".
  static String labelFor(MedicalFinding f) {
    final v = f.valueNumeric;
    switch (f.findingCode) {
      case 'hepatic_steatosis':
        return f.reportedGrade == null
            ? 'Fatty infiltration reported'
            : 'Grade ${f.reportedGrade} fatty infiltration';
      case 'cancer_primary_site':
        return [
          'Reported primary site${f.siteDescription != null ? ': ${f.siteDescription}' : ''}',
          if (f.reportedStage != null) 'Stage ${f.reportedStage}',
        ].join(' · ');
      case 'cancer_suspected':
        return 'Suspected finding (not confirmed)';
      case 'nonspecific_st_t_changes':
        return 'Non-specific ST-T changes';
    }
    if (v != null) {
      return '${f.measurementName ?? f.findingCode} ${_fmt(v)}${f.unit == null
          ? ''
          : f.unit == '%'
          ? '%'
          : ' ${f.unit}'}';
    }
    return f.findingCode.replaceAll('_', ' ');
  }

  static const _organs = <String, (List<String>, List<String>)>{
    'liver': (
      ['alt_level', 'ast_level', 'alp_level', 'bilirubin_total', 'liver_span'],
      [
        'hepatic_steatosis',
        'cirrhotic_morphology',
        'liver_lesion_indeterminate',
      ],
    ),
    'heart': (
      ['lvef', 'ldl_level', 'coronary_stenosis'],
      ['nonspecific_st_t_changes', 'cardiomegaly'],
    ),
    'body': (
      <String>[],
      ['cancer_primary_site', 'cancer_metastatic_site', 'cancer_suspected'],
    ),
  };

  static (double?, double?) _range(String? s) {
    final m = RegExp(r'([\d.]+)\s*-\s*([\d.]+)').firstMatch(s ?? '');
    if (m == null) return (null, null);
    return (double.tryParse(m.group(1)!), double.tryParse(m.group(2)!));
  }

  Future<List<OrganTrend>> organTrends(Session s, Patient p) async {
    final (ready, byReport, _) = await _load(s, p);
    final out = <OrganTrend>[];
    for (final MapEntry(key: organ, value: (seriesCodes, descriptorCodes))
        in _organs.entries) {
      final series = <String, TrendSeries>{};
      final descriptors = <DescriptorPoint>[];
      final reportIds = <int>{};
      DateTime? last;
      for (final r in ready) {
        final date = r.reportDate;
        for (final f in byReport[r.id] ?? const <MedicalFinding>[]) {
          if (!activatingReviewStatuses.contains(f.reviewStatus)) continue;
          final isSeries = seriesCodes.contains(f.findingCode);
          final isDescriptor = descriptorCodes.contains(f.findingCode);
          if (!isSeries && !isDescriptor) continue;
          reportIds.add(r.id!);
          last = _when(r);
          if (date == null) continue; // undated reports are not plotted
          if (isSeries && f.valueNumeric != null && f.unit != null) {
            var value = f.valueNumeric!, unit = f.unit!;
            if (f.findingCode == 'liver_span' && unit == 'mm') {
              value = value / 10;
              unit = 'cm';
            }
            final key = '${f.findingCode}|$unit';
            final (lo, hi) = _range(f.referenceRange);
            final ts = series.putIfAbsent(
              key,
              () => TrendSeries(
                code: f.findingCode,
                label: f.measurementName ?? f.findingCode,
                unit: unit,
                refLow: lo,
                refHigh: hi,
                points: [],
              ),
            );
            ts.refLow ??= lo;
            ts.refHigh ??= hi;
            ts.points.add(
              TrendPoint(date: date, value: value, reportId: r.id!),
            );
          } else if (isDescriptor) {
            descriptors.add(
              DescriptorPoint(
                date: date,
                label: labelFor(f),
                findingCode: f.findingCode,
                reportId: r.id!,
              ),
            );
          }
        }
      }
      out.add(
        OrganTrend(
          organ: organ,
          reportCount: reportIds.length,
          lastReportDate: last,
          series: series.values.toList(),
          descriptors: descriptors,
        ),
      );
    }
    return out;
  }
}
