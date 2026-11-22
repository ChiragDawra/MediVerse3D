import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';

import 'project_paths.dart';

/// A synthetic report fixture from `fixtures/reports/<key>.json`, optionally
/// with a generated `<key>.pdf` used to exercise the upload flow.
class ReportFixture {
  ReportFixture({
    required this.fixtureKey,
    required this.assignedSyntheaPatientId,
    required this.title,
    required this.reportType,
    required this.reportDate,
    required this.text,
    required this.extraction,
    this.expected = const {},
    this.pdfSha256,
  });

  final String fixtureKey;

  /// Null for evaluation-only fixtures (`fixtures/reports/eval/`).
  final String? assignedSyntheaPatientId;

  /// Hand-labeled expected outcome (scene, parameters, warnings).
  final Map<String, dynamic> expected;
  final String title;
  final String reportType;
  final DateTime? reportDate;
  final String text;

  /// Ground-truth extraction in the strict snake_case schema.
  final Map<String, dynamic> extraction;
  final String? pdfSha256;

  factory ReportFixture.fromJson(Map<String, dynamic> j, {String? pdfSha256}) {
    final date = j['reportDate'] as String?;
    return ReportFixture(
      fixtureKey: j['fixtureKey'] as String,
      assignedSyntheaPatientId: j['assignedSyntheaPatientId'] as String?,
      expected: (j['expected'] as Map?)?.cast<String, dynamic>() ?? const {},
      title: j['title'] as String,
      reportType: j['reportType'] as String,
      reportDate: date == null ? null : DateTime.parse('${date}T00:00:00Z'),
      text: j['text'] as String,
      extraction: (j['extraction'] as Map).cast<String, dynamic>(),
      pdfSha256: pdfSha256,
    );
  }
}

class FixtureRepository {
  FixtureRepository({String? dir, List<String>? extraDirs})
    : dir = dir ?? ProjectPaths.instance.fixturesDir,
      extraDirs =
          extraDirs ??
          (dir == null
              ? ['${ProjectPaths.instance.fixturesDir}/demo_pack']
              : const []);

  /// Additional folders (default: the generated demo pack).
  final List<String> extraDirs;

  final String dir;
  List<ReportFixture>? _cache;

  List<ReportFixture> all() {
    if (_cache != null) return _cache!;
    final files = <File>[
      for (final path in [dir, ...extraDirs])
        if (Directory(path).existsSync())
          ...(Directory(path)
              .listSync()
              .whereType<File>()
              .where((f) => f.path.endsWith('.json'))
              .toList()
            ..sort((a, b) => a.path.compareTo(b.path))),
    ];
    return _cache = [
      for (final f in files)
        () {
          final pdf = File(f.path.replaceAll(RegExp(r'\.json$'), '.pdf'));
          final sha = pdf.existsSync()
              ? sha256.convert(pdf.readAsBytesSync()).toString()
              : null;
          return ReportFixture.fromJson(
            jsonDecode(f.readAsStringSync()) as Map<String, dynamic>,
            pdfSha256: sha,
          );
        }(),
    ];
  }

  List<ReportFixture> forSyntheaPatient(String syntheaId) =>
      all().where((f) => f.assignedSyntheaPatientId == syntheaId).toList();

  ReportFixture? byKey(String key) =>
      all().where((f) => f.fixtureKey == key).firstOrNull;

  ReportFixture? byPdfSha256(String sha) =>
      all().where((f) => f.pdfSha256 == sha).firstOrNull;
}
