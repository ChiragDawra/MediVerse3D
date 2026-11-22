import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'access.dart';
import 'project_paths.dart';

/// Minimal RFC 4180 CSV reader (quoted fields, escaped quotes, CRLF).
List<Map<String, String>> readCsv(String path) {
  final text = File(path).readAsStringSync();
  final rows = <List<String>>[];
  var row = <String>[];
  final field = StringBuffer();
  var inQuotes = false;
  for (var i = 0; i < text.length; i++) {
    final c = text[i];
    if (inQuotes) {
      if (c == '"') {
        if (i + 1 < text.length && text[i + 1] == '"') {
          field.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        field.write(c);
      }
    } else if (c == '"') {
      inQuotes = true;
    } else if (c == ',') {
      row.add(field.toString());
      field.clear();
    } else if (c == '\n' || c == '\r') {
      if (c == '\r' && i + 1 < text.length && text[i + 1] == '\n') i++;
      row.add(field.toString());
      field.clear();
      if (row.length > 1 || row.first.isNotEmpty) rows.add(row);
      row = <String>[];
    } else {
      field.write(c);
    }
  }
  if (field.isNotEmpty || row.isNotEmpty) {
    row.add(field.toString());
    rows.add(row);
  }
  if (rows.isEmpty) return [];
  final header = rows.first;
  return [
    for (final r in rows.skip(1))
      {
        for (var j = 0; j < header.length; j++)
          header[j]: j < r.length ? r[j] : '',
      },
  ];
}

/// Parses Synthea dates (`YYYY-MM-DD` or ISO-8601 with `Z`) as UTC.
DateTime? parseSyntheaDate(String? raw) {
  if (raw == null || raw.trim().isEmpty) return null;
  final s = raw.trim();
  return s.length == 10
      ? DateTime.parse('${s}T00:00:00Z')
      : DateTime.parse(s).toUtc();
}

String? _blank(String? s) => (s == null || s.trim().isEmpty) ? null : s;

class SeedSummary {
  SeedSummary(this.patients, this.observations, this.conditions, this.source);
  final int patients;
  final int observations;
  final int conditions;
  final String source;
  @override
  String toString() =>
      'patients=$patients observations=$observations conditions=$conditions source=$source';
}

/// Idempotent import of the Synthea subset. Safe to run on every start:
/// patients are matched by Synthea ID, rows by unique indexes
/// (insert with `ignoreConflicts`).
class SyntheaSeeder {
  SyntheaSeeder({String? dir})
    : dir = dir ?? ProjectPaths.instance.syntheaSubsetDir;

  final String dir;

  bool get subsetAvailable => [
    'patients',
    'observations',
    'conditions',
  ].every((f) => File('$dir/$f.csv').existsSync());

  Future<SeedSummary> seed(
    Session session, {
    String ownerId = demoOwnerId,
  }) async {
    if (!subsetAvailable) {
      session.log(
        'Synthea subset not found at $dir; seeding a labeled temporary fixture.',
        level: LogLevel.warning,
      );
      return _seedTemporaryFixture(session, ownerId);
    }

    final now = DateTime.now().toUtc();
    final patientRows = readCsv('$dir/patients.csv');
    final encounters = File('$dir/encounters.csv').existsSync()
        ? {for (final e in readCsv('$dir/encounters.csv')) e['Id']!: e}
        : <String, Map<String, String>>{};

    final idBySynthea = <String, int>{};
    for (final r in patientRows) {
      final sid = r['Id']!;
      var p = await Patient.db.findFirstRow(
        session,
        where: (t) => t.syntheaId.equals(sid),
      );
      p ??= await Patient.db.insertRow(
        session,
        Patient(
          ownerId: ownerId,
          syntheaId: sid,
          displayName: '${r['FIRST']} ${r['LAST']}'.trim(),
          birthDate: parseSyntheaDate(r['BIRTHDATE']),
          deathDate: parseSyntheaDate(r['DEATHDATE']),
          gender: _blank(r['GENDER']),
          city: _blank(r['CITY']),
          state: _blank(r['STATE']),
          dataSource: 'synthea_csv',
          isSynthetic: true,
          importedAt: now,
        ),
      );
      idBySynthea[sid] = p.id!;
    }

    final observations = <ClinicalObservation>[];
    for (final r in readCsv('$dir/observations.csv')) {
      final pid = idBySynthea[r['PATIENT']];
      final observedAt = parseSyntheaDate(r['DATE']);
      if (pid == null || observedAt == null) continue;
      final enc = encounters[r['ENCOUNTER']];
      final raw = r['VALUE'] ?? '';
      observations.add(
        ClinicalObservation(
          patientId: pid,
          observedAt: observedAt,
          category: _blank(r['CATEGORY']),
          codeSystem: 'LOINC',
          code: r['CODE']!,
          description: r['DESCRIPTION'] ?? '',
          valueNumeric: r['TYPE'] == 'numeric' ? double.tryParse(raw) : null,
          valueText: raw,
          unit: _blank(r['UNITS']),
          encounterId: _blank(r['ENCOUNTER']),
          encounterClass: _blank(enc?['ENCOUNTERCLASS']),
          encounterDescription: _blank(enc?['DESCRIPTION']),
          source: 'synthea:observations.csv',
        ),
      );
    }

    final conditions = <PatientCondition>[];
    for (final r in readCsv('$dir/conditions.csv')) {
      final pid = idBySynthea[r['PATIENT']];
      final start = parseSyntheaDate(r['START']);
      if (pid == null || start == null) continue;
      conditions.add(
        PatientCondition(
          patientId: pid,
          startDate: start,
          stopDate: parseSyntheaDate(r['STOP']),
          codeSystem: r['SYSTEM'] ?? 'SNOMED-CT',
          code: r['CODE']!,
          description: r['DESCRIPTION'] ?? '',
          encounterId: _blank(r['ENCOUNTER']),
          source: 'synthea:conditions.csv',
        ),
      );
    }

    const chunk = 500;
    for (var i = 0; i < observations.length; i += chunk) {
      await ClinicalObservation.db.insert(
        session,
        observations.sublist(i, (i + chunk).clamp(0, observations.length)),
        ignoreConflicts: true,
        noReturn: true,
      );
    }
    for (var i = 0; i < conditions.length; i += chunk) {
      await PatientCondition.db.insert(
        session,
        conditions.sublist(i, (i + chunk).clamp(0, conditions.length)),
        ignoreConflicts: true,
        noReturn: true,
      );
    }

    return SeedSummary(
      idBySynthea.length,
      await ClinicalObservation.db.count(session),
      await PatientCondition.db.count(session),
      'synthea_csv',
    );
  }

  /// Used only when the Synthea subset is missing. Every row is labeled
  /// `temporary_fixture`; values are placeholders, not Synthea data.
  Future<SeedSummary> _seedTemporaryFixture(
    Session session,
    String ownerId,
  ) async {
    const sid = 'temporary-fixture-001';
    var p = await Patient.db.findFirstRow(
      session,
      where: (t) => t.syntheaId.equals(sid),
    );
    p ??= await Patient.db.insertRow(
      session,
      Patient(
        ownerId: ownerId,
        syntheaId: sid,
        displayName: 'TEMPORARY TEST FIXTURE (not Synthea)',
        dataSource: 'temporary_fixture',
        isSynthetic: true,
        importedAt: DateTime.now().toUtc(),
      ),
    );
    await ClinicalObservation.db.insert(
      session,
      [
        ClinicalObservation(
          patientId: p.id!,
          observedAt: DateTime.utc(2024, 1, 1),
          category: 'laboratory',
          codeSystem: 'LOINC',
          code: '1742-6',
          description: 'TEMPORARY FIXTURE placeholder (ALT)',
          valueNumeric: 30,
          valueText: '30',
          unit: 'U/L',
          source: 'temporary_fixture',
        ),
      ],
      ignoreConflicts: true,
    );
    return SeedSummary(1, 1, 0, 'temporary_fixture');
  }
}
