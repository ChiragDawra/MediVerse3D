import '../generated/protocol.dart';
import 'vocabulary.dart';

/// A finding proposed by an extraction adapter, before validation.
/// Mirrors the strict JSON schema in `extraction_schema.dart`.
class DraftFinding {
  DraftFinding({
    required this.findingKey,
    required this.category,
    required this.findingCode,
    required this.diagnosticStatus,
    required this.evidenceQuote,
    this.organ,
    this.laterality,
    this.siteDescription,
    this.reportedGrade,
    this.reportedStage,
    this.measurementName,
    this.valueNumeric,
    this.valueText,
    this.unit,
    this.referenceRange,
    this.method,
    this.evidencePage,
    this.proposedSceneKey,
    this.part,
  });

  final String findingKey;
  final String category;
  final String findingCode;
  final String diagnosticStatus;
  final String evidenceQuote;
  final String? organ;
  final String? laterality;
  final String? siteDescription;
  final String? reportedGrade;
  final String? reportedStage;
  final String? measurementName;
  final double? valueNumeric;
  final String? valueText;
  final String? unit;
  final String? referenceRange;
  final String? method;
  final int? evidencePage;

  /// AI-suggested scene key. Recorded only as a warning; never trusted.
  final String? proposedSceneKey;

  /// Named organ part suggested by the extractor (validated against
  /// [organParts]).
  final String? part;

  static String? _str(Map<String, dynamic> j, String k) {
    final v = j[k];
    if (v == null) return null;
    final s = v.toString().trim();
    return s.isEmpty ? null : s;
  }

  /// Parses the snake_case JSON shape used by fixtures and Gemini output.
  factory DraftFinding.fromJson(Map<String, dynamic> j, int index) {
    final evidence = (j['evidence'] as Map?)?.cast<String, dynamic>() ?? {};
    final m = (j['measurement'] as Map?)?.cast<String, dynamic>() ?? {};
    final value = m['value'];
    return DraftFinding(
      findingKey: _str(j, 'finding_id') ?? 'f${index + 1}',
      category: _str(j, 'category') ?? Categories.unsupported,
      findingCode: _str(j, 'finding_code') ?? 'unknown',
      diagnosticStatus: _str(j, 'diagnostic_status') ?? 'not_specified',
      evidenceQuote: _str(evidence, 'quote') ?? '',
      evidencePage: evidence['page'] is num
          ? (evidence['page'] as num).toInt()
          : null,
      organ: _str(j, 'organ'),
      laterality: _str(j, 'laterality'),
      siteDescription: _str(j, 'site_description'),
      reportedGrade: _str(j, 'reported_grade'),
      reportedStage: _str(j, 'reported_stage'),
      measurementName: _str(m, 'name'),
      valueNumeric: value is num ? value.toDouble() : null,
      valueText: _str(m, 'value_text'),
      unit: _str(m, 'unit'),
      referenceRange: _str(m, 'reference_range'),
      method: _str(j, 'method'),
      proposedSceneKey: _str(j, 'visualization_key'),
      part: _str(j, 'part'),
    );
  }
}

/// Deterministic validation of adapter output. The validator never upgrades
/// certainty or invents values; it only normalizes, downgrades and warns.
class FindingValidator {
  const FindingValidator();

  /// Validates [drafts] for [reportId]. When [sourceText] is available every
  /// evidence quote is checked verbatim against it.
  List<MedicalFinding> validate({
    required int reportId,
    required List<DraftFinding> drafts,
    String? sourceText,
  }) {
    final normalizedSource = sourceText == null
        ? null
        : normalizeForQuote(sourceText);
    final results = <MedicalFinding>[];
    final seenKeys = <String>{};

    for (final d in drafts) {
      final warnings = <String>[];

      var category = d.category;
      if (!Categories.all.contains(category)) {
        warnings.add('Unknown category "$category"; treated as unsupported.');
        category = Categories.unsupported;
      }

      var code = d.findingCode;
      if (!findingCodeUnits.containsKey(code)) {
        warnings.add('Unsupported finding code "$code"; text only.');
        code = 'unknown';
        category = Categories.unsupported;
      }

      var status = d.diagnosticStatus;
      if (!diagnosticStatuses.contains(status)) {
        warnings.add(
          'Unknown diagnostic status "$status"; set to not_specified.',
        );
        status = 'not_specified';
      }

      var key = d.findingKey;
      if (!seenKeys.add(key)) {
        key = '${key}_${results.length + 1}';
        warnings.add('Duplicate finding ID renamed to $key.');
      }

      final quote = d.evidenceQuote.trim();
      var quoteVerified = false;
      if (quote.isEmpty) {
        warnings.add(
          'Missing evidence quote; this finding cannot activate a 3D overlay.',
        );
      } else if (normalizedSource == null) {
        warnings.add(
          'Quote not verifiable automatically (no extracted text); review against the document.',
        );
      } else if (normalizedSource.contains(normalizeForQuote(quote))) {
        quoteVerified = true;
      } else {
        warnings.add(
          'Evidence quote was not found verbatim in the document text.',
        );
      }

      // Units must match the allowlist for the code.
      final allowedUnits = findingCodeUnits[code] ?? const <String>{};
      var unit = d.unit;
      var value = d.valueNumeric;
      if (allowedUnits.isEmpty && value != null) {
        warnings.add(
          'Numeric value ignored: "$code" is a categorical finding.',
        );
        value = null;
        unit = null;
      } else if (allowedUnits.isNotEmpty) {
        if (value == null) {
          warnings.add('No numeric value stated for "$code".');
        } else if (unit == null || !allowedUnits.contains(unit)) {
          warnings.add(
            'Unit "${unit ?? 'none'}" not accepted for "$code" (allowed: ${allowedUnits.join(', ')}).',
          );
        }
      }
      if (value != null && (code == 'lvef' || code == 'coronary_stenosis')) {
        if (value < 0 || value > 100) {
          warnings.add('Percentage $value is outside 0–100; review required.');
        }
      }

      // Grades: normalize steatosis grades; flag anything unrecognized.
      var grade = d.reportedGrade;
      if (grade != null && code == 'hepatic_steatosis') {
        final g = normalizeGrade(grade);
        if (g == null) {
          warnings.add(
            'Unrecognized steatosis grade "$grade"; kept as written.',
          );
        } else {
          grade = g;
        }
      }

      // Stage must be literally present in the evidence; never inferred.
      var stage = d.reportedStage;
      if (stage != null && !quote.toLowerCase().contains('stage')) {
        warnings.add(
          'Stage dropped: the evidence quote does not state a stage.',
        );
        stage = null;
      }

      if (d.proposedSceneKey != null) {
        warnings.add(
          'AI-proposed scene "${d.proposedSceneKey}" ignored; the server maps scenes deterministically.',
        );
      }

      results.add(
        MedicalFinding(
          reportId: reportId,
          findingKey: key,
          category: category,
          organ: d.organ,
          findingCode: code,
          diagnosticStatus: status,
          laterality: d.laterality,
          siteDescription: d.siteDescription,
          reportedGrade: grade,
          reportedStage: stage,
          measurementName: d.measurementName,
          valueNumeric: value,
          valueText: d.valueText,
          unit: unit,
          referenceRange: d.referenceRange,
          method: d.method,
          evidenceQuote: quote,
          evidencePage: d.evidencePage,
          organPart: organParts.contains(d.part)
              ? d.part
              : defaultPartFor(code, d.organ),
          quoteVerified: quoteVerified,
          reviewStatus: 'draft',
          editedFields: const [],
          warnings: warnings,
        ),
      );
    }

    _flagContradictions(results);
    return results;
  }

  /// Same finding code with different grade or value in one report.
  void _flagContradictions(List<MedicalFinding> findings) {
    final byCode = <String, List<MedicalFinding>>{};
    for (final f in findings) {
      if (f.findingCode == 'unknown') continue;
      byCode.putIfAbsent(f.findingCode, () => []).add(f);
    }
    for (final group in byCode.values) {
      if (group.length < 2) continue;
      final grades = group.map((f) => f.reportedGrade).toSet();
      final values = group.map((f) => f.valueNumeric).toSet();
      if (grades.length > 1 || values.length > 1) {
        for (final f in group) {
          f.warnings = [
            ...?f.warnings,
            'Conflicting values for "${f.findingCode}" in this report; correct before confirming.',
          ];
        }
      }
    }
  }
}
