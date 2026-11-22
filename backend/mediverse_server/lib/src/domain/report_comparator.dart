import '../generated/protocol.dart';
import 'vocabulary.dart';

/// Compares two reports using only compatible, reviewed findings.
///
/// Wording is neutral (PRD 15.2): increased, decreased, unchanged as written,
/// different reported descriptions, not comparable. Never better/worse.
class ReportComparator {
  const ReportComparator();

  static const notice =
      'Neutral comparison of what each report states. It is not a clinical '
      'assessment of improvement or worsening.';

  List<ComparisonItem> compare(ReportDetail older, ReportDetail newer) {
    List<MedicalFinding> usable(ReportDetail d) => d.findings
        .where((f) => activatingReviewStatuses.contains(f.reviewStatus))
        .toList();

    final a = usable(older);
    final b = usable(newer);
    final codes = <String>{
      ...a.map((f) => f.findingCode),
      ...b.map((f) => f.findingCode),
    }..remove('unknown');

    final items = <ComparisonItem>[];
    for (final code in codes.toList()..sort()) {
      final fa = a.where((f) => f.findingCode == code).firstOrNull;
      final fb = b.where((f) => f.findingCode == code).firstOrNull;
      items.add(_compareOne(code, fa, fb, older.report, newer.report));
    }
    return items;
  }

  ComparisonItem _compareOne(
    String code,
    MedicalFinding? a,
    MedicalFinding? b,
    MedicalReport ra,
    MedicalReport rb,
  ) {
    final label = (a ?? b)!.measurementName ?? code.replaceAll('_', ' ');
    ComparisonItem item(String status, String note) => ComparisonItem(
      findingCode: code,
      label: label,
      olderValue: a == null ? null : _display(a),
      newerValue: b == null ? null : _display(b),
      unit: (b ?? a)?.unit,
      status: status,
      note: note,
      olderQuote: a?.evidenceQuote,
      newerQuote: b?.evidenceQuote,
      olderMethod: a?.method ?? (a == null ? null : ra.reportType),
      newerMethod: b?.method ?? (b == null ? null : rb.reportType),
    );

    if (a == null) {
      return item('only_in_newer', 'Only the newer report states this.');
    }
    if (b == null) {
      return item('only_in_older', 'Only the older report states this.');
    }

    if (ra.reportDate == null || rb.reportDate == null) {
      return item(
        'not_comparable',
        'A report date is missing; order is by upload date only.',
      );
    }

    final methodA = (a.method ?? ra.reportType).toLowerCase();
    final methodB = (b.method ?? rb.reportType).toLowerCase();
    if (methodA != methodB) {
      return item(
        'not_comparable',
        'Different methods ($methodA vs $methodB); not directly comparable.',
      );
    }

    final certaintyNote = a.diagnosticStatus != b.diagnosticStatus
        ? ' Certainty differs (${a.diagnosticStatus} vs ${b.diagnosticStatus}); this is a difference in certainty, not improvement.'
        : '';

    if (code.startsWith('cancer_')) {
      final same =
          a.reportedStage == b.reportedStage &&
          a.siteDescription == b.siteDescription;
      return item(
        same ? 'unchanged_as_written' : 'different_reported_descriptions',
        'Stage is a classification; no spread or improvement is inferred.$certaintyNote',
      );
    }

    final units = findingCodeUnits[code] ?? const <String>{};
    if (units.isEmpty) {
      // Categorical descriptor (e.g. steatosis grade).
      final ga = a.reportedGrade ?? a.valueText;
      final gb = b.reportedGrade ?? b.valueText;
      if (ga == gb) {
        return item(
          'unchanged_as_written',
          'Same description in both reports.$certaintyNote',
        );
      }
      return item(
        'different_reported_descriptions',
        'Different reported descriptions; this does not establish clinical progression.$certaintyNote',
      );
    }

    // Numeric: same unit (or convertible length), both values present.
    double? va = a.valueNumeric;
    double? vb = b.valueNumeric;
    if (va == null || vb == null) {
      return item('not_comparable', 'A numeric value is missing.');
    }
    if (a.unit != b.unit) {
      final ca = toCentimetres(va, a.unit);
      final cb = toCentimetres(vb, b.unit);
      if (ca == null || cb == null) {
        return item(
          'not_comparable',
          'Different units (${a.unit} vs ${b.unit}).',
        );
      }
      va = ca;
      vb = cb;
    }
    if (va == vb) {
      return item(
        'unchanged_as_written',
        'Same value in both reports.$certaintyNote',
      );
    }
    final dir = vb > va ? 'increased' : 'decreased';
    return item(
      dir,
      'Value $dir between ${_date(ra)} and ${_date(rb)}. Measurement variation is possible.$certaintyNote',
    );
  }

  String _display(MedicalFinding f) {
    if (f.valueNumeric != null) {
      final v = f.valueNumeric!;
      final s = v == v.roundToDouble() ? v.toStringAsFixed(0) : v.toString();
      return f.unit == null ? s : '$s ${f.unit}';
    }
    if (f.reportedGrade != null) return 'Grade ${f.reportedGrade}';
    if (f.reportedStage != null) return 'Stage ${f.reportedStage}';
    return f.valueText ?? f.diagnosticStatus;
  }

  String _date(MedicalReport r) =>
      r.reportDate?.toIso8601String().substring(0, 10) ?? 'unknown date';
}
