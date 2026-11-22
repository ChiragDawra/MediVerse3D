import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../domain/finding_validator.dart';
import '../generated/protocol.dart';
import 'access.dart';
import 'project_paths.dart';
import 'synthea_seeder.dart' show readCsv;

/// Imports `datasets/generated/*.csv` (1,000 synthetic patients, 10,000
/// reports) as pre-reviewed synthetic history. Reports flagged
/// `held_for_demo` are skipped: they are added live from the demo library.
/// Idempotent: does nothing once all generated patients exist.
class GeneratedDatasetSeeder {
  GeneratedDatasetSeeder({String? dir})
    : dir = dir ?? '${ProjectPaths.instance.root}/datasets/generated';

  final String dir;
  static const _validator = FindingValidator();

  bool get available => ['patients', 'reports', 'findings'].every(
    (f) => File('$dir/$f.csv').existsSync(),
  );

  static DateTime? _date(String? s) =>
      (s == null || s.isEmpty) ? null : DateTime.parse('${s}T00:00:00Z');

  static String? _blank(String? s) => (s == null || s.isEmpty) ? null : s;

  /// [limitPatients] seeds only the first N patients (tests).
  Future<String> seed(
    Session session, {
    String ownerId = demoOwnerId,
    int? limitPatients,
  }) async {
    if (!available) return 'skipped: $dir not found';
    var patientRows = readCsv('$dir/patients.csv');
    if (limitPatients != null) {
      patientRows = patientRows.take(limitPatients).toList();
    }
    final existing = await Patient.db.count(
      session,
      where: (t) => t.dataSource.equals('generated'),
    );
    if (existing >= patientRows.length) {
      return 'already seeded ($existing generated patients)';
    }

    final wanted = {for (final r in patientRows) r['patient_id']!};
    final reportRows = readCsv('$dir/reports.csv')
        .where(
          (r) => wanted.contains(r['patient_id']) && r['held_for_demo'] != '1',
        )
        .toList();
    final findingsByReport = <String, List<Map<String, String>>>{};
    for (final f in readCsv('$dir/findings.csv')) {
      findingsByReport.putIfAbsent(f['report_id']!, () => []).add(f);
    }
    final now = DateTime.now().toUtc();

    return session.db.transaction((tx) async {
      final have = {
        for (final p in await Patient.db.find(
          session,
          where: (t) => t.dataSource.equals('generated'),
          transaction: tx,
        ))
          p.syntheaId!: p,
      };
      final newRows = patientRows
          .where((r) => !have.containsKey(r['patient_id']))
          .toList();
      final inserted = <Patient>[];
      for (var i = 0; i < newRows.length; i += 500) {
        inserted.addAll(
          await Patient.db.insert(session, [
            for (final r in newRows.skip(i).take(500))
              Patient(
                ownerId: ownerId,
                syntheaId: r['patient_id'],
                displayName: r['display_name']!,
                birthDate: _date(r['birth_date']),
                gender: _blank(r['sex']),
                dataSource: 'generated',
                isSynthetic: true,
                importedAt: now,
              ),
          ], transaction: tx),
        );
      }
      final idByExternal = {for (final p in inserted) p.syntheaId!: p.id!};
      final rowByExternal = {for (final r in newRows) r['patient_id']!: r};
      await PatientProfile.db.insert(
        session,
        [
          for (final p in inserted)
            PatientProfile(
              patientId: p.id!,
              ownerId: ownerId,
              heightCm: double.tryParse(
                rowByExternal[p.syntheaId]!['height_cm'] ?? '',
              ),
              weightKg: double.tryParse(
                rowByExternal[p.syntheaId]!['weight_kg'] ?? '',
              ),
              bloodGroup: _blank(rowByExternal[p.syntheaId]!['blood_group']),
              updatedAt: now,
            ),
        ],
        transaction: tx,
        ignoreConflicts: true,
      );

      final reportsToAdd = reportRows
          .where((r) => idByExternal.containsKey(r['patient_id']))
          .toList();
      var reportCount = 0, findingCount = 0;
      for (var i = 0; i < reportsToAdd.length; i += 500) {
        final chunk = reportsToAdd.skip(i).take(500).toList();
        final rows = await MedicalReport.db.insert(session, [
          for (final r in chunk)
            () {
              final date = _date(r['report_date']);
              final fs = findingsByReport[r['report_id']] ?? const [];
              final textOnly =
                  fs.isEmpty || fs.every((f) => f['finding_code'] == 'unknown');
              return MedicalReport(
                patientId: idByExternal[r['patient_id']]!,
                ownerId: ownerId,
                fixtureKey: 'dataset:${r['report_id']}',
                title: r['title']!,
                reportType: r['report_type']!,
                reportDate: date,
                reportDateStatus: date == null ? 'missing' : 'reported',
                uploadedAt: date ?? now,
                processingStatus: textOnly
                    ? 'unsupported_text_only'
                    : 'scene_ready',
                source: 'synthetic_dataset',
                extractionAdapter: 'dataset-ground-truth',
                extractionVersion: 'generated-v1',
                sourceText: r['text'],
                isSynthetic: true,
                consentVersion: 'synthetic-dataset',
              );
            }(),
        ], transaction: tx);
        reportCount += rows.length;

        final findings = <MedicalFinding>[];
        for (final report in rows) {
          final csvId = report.fixtureKey!.substring('dataset:'.length);
          final drafts = [
            for (final f
                in findingsByReport[csvId] ?? const <Map<String, String>>[])
              DraftFinding(
                findingKey: f['finding_key']!,
                category: f['category']!,
                findingCode: f['finding_code']!,
                diagnosticStatus: f['diagnostic_status']!,
                evidenceQuote: f['evidence_quote']!,
                evidencePage: int.tryParse(f['evidence_page'] ?? ''),
                organ: _blank(f['organ']),
                part: _blank(f['part']),
                laterality: _blank(f['laterality']),
                siteDescription: _blank(f['site_description']),
                reportedGrade: _blank(f['reported_grade']),
                reportedStage: _blank(f['reported_stage']),
                measurementName: _blank(f['measurement_name']),
                valueNumeric: double.tryParse(f['value'] ?? ''),
                unit: _blank(f['unit']),
                referenceRange: _blank(f['reference_range']),
                method: _blank(f['method']),
              ),
          ];
          // Synthetic history is stored as already reviewed.
          for (final m in _validator.validate(
            reportId: report.id!,
            drafts: drafts,
            sourceText: report.sourceText,
          )) {
            m.reviewStatus = 'confirmed';
            findings.add(m);
          }
        }
        for (var j = 0; j < findings.length; j += 2000) {
          await MedicalFinding.db.insert(
            session,
            findings.skip(j).take(2000).toList(),
            transaction: tx,
            noReturn: true,
          );
        }
        findingCount += findings.length;
      }
      return 'patients=${inserted.length} reports=$reportCount findings=$findingCount source=generated';
    });
  }
}
