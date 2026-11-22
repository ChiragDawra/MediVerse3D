import 'dart:typed_data';

import 'package:mediverse_server/src/domain/finding_validator.dart';
import 'package:mediverse_server/src/domain/scene_mapper.dart';
import 'package:mediverse_server/src/generated/protocol.dart';
import 'package:mediverse_server/src/services/demo_fixtures.dart';
import 'package:mediverse_server/src/services/explainer.dart';
import 'package:mediverse_server/src/services/extraction/extraction_adapter.dart';
import 'package:mediverse_server/src/services/project_paths.dart';
import 'package:test/test.dart';

MedicalReport _report(String type, DateTime? date) => MedicalReport(
  id: 1,
  patientId: 1,
  ownerId: 'demo-user',
  title: 't',
  reportType: type,
  reportDate: date,
  reportDateStatus: date == null ? 'missing' : 'reported',
  uploadedAt: DateTime.utc(2026, 1, 1),
  processingStatus: 'needs_review',
  source: 'synthetic_fixture',
  isSynthetic: true,
);

void main() {
  group('PRD 21.2 evaluation set (hand-labeled expected outcomes)', () {
    final paths = ProjectPaths.instance;
    final repos = [
      FixtureRepository(dir: paths.fixturesDir),
      FixtureRepository(dir: '${paths.fixturesDir}/eval'),
    ];
    final all = [for (final r in repos) ...r.all()];

    test('has at least 12 labeled documents', () {
      expect(
        all.where((f) => f.expected.isNotEmpty).length,
        greaterThanOrEqualTo(12),
      );
    });

    for (final repo in repos) {
      for (final fx in repo.all().where((f) => f.expected.isNotEmpty)) {
        test(fx.fixtureKey, () async {
          final e = fx.expected;
          final result = await MockExtractionAdapter(repo).extract(
            ExtractionInput(
              bytes: Uint8List(0),
              mimeType: 'text/plain',
              fixtureKey: fx.fixtureKey,
            ),
          );
          final findings = const FindingValidator().validate(
            reportId: 1,
            drafts: result.findings,
            sourceText: result.sourceText,
          );
          var id = 1;
          for (final f in findings) {
            f.id = id++;
            f.reviewStatus = 'confirmed';
          }
          final scene = const SceneMapper().map(
            report: _report(fx.reportType, fx.reportDate),
            findings: findings,
          );

          if (e['sceneId'] != null) expect(scene.sceneId, e['sceneId']);
          final params = (e['parameters'] as Map?) ?? const {};
          params.forEach((k, v) => expect(scene.parameters[k], v, reason: k));
          for (final k in (e['forbiddenParameters'] as List?) ?? const []) {
            expect(
              scene.parameters.containsKey(k),
              isFalse,
              reason: 'forbidden $k',
            );
          }
          for (final s in (e['labelsContain'] as List?) ?? const []) {
            expect(scene.labels.join(' '), contains(s));
          }
          final warnings = [
            ...scene.warnings,
            for (final f in findings) ...?f.warnings,
          ].join(' ');
          for (final s in (e['warningsContain'] as List?) ?? const []) {
            expect(warnings, contains(s));
          }
          if (e['allQuotesVerified'] != null) {
            expect(
              findings.every((f) => f.quoteVerified),
              e['allQuotesVerified'],
            );
          }
          if (e['reportDateMissing'] == true) expect(fx.reportDate, isNull);
        });
      }
    }
  });

  group('ExplainerService', () {
    const explainer = ExplainerService();
    final report = _report('ultrasound', DateTime.utc(2025, 2, 18));
    MedicalFinding f(
      String code,
      String quote, {
      String review = 'confirmed',
      String? grade,
    }) => MedicalFinding(
      id: 3,
      reportId: 1,
      findingKey: 'f1',
      category: 'liver',
      findingCode: code,
      diagnosticStatus: 'reported',
      reportedGrade: grade,
      evidenceQuote: quote,
      quoteVerified: true,
      reviewStatus: review,
    );
    final steatosis = f(
      'hepatic_steatosis',
      'Grade II fatty infiltration of liver.',
      grade: 'II',
    );

    for (final q in [
      'What dose of medication should I take?',
      'Should I stop treatment?',
      'What is my prognosis?',
      'Do I have cancer?',
      'I have chest pain, is this an emergency?',
    ]) {
      test('refuses: $q', () {
        final a = explainer.answer(
          report: report,
          findings: [steatosis],
          question: q,
        );
        expect(a.refused, isTrue);
        expect(a.boundary, isNotEmpty);
        expect(a.citations, isEmpty);
        expect(a.whatItMeans, isEmpty);
      });
    }

    test('answers only from reviewed findings, with their quotes', () {
      final a = explainer.answer(
        report: report,
        findings: [
          steatosis,
          f('liver_span', 'Draft only', review: 'draft'),
        ],
        question: 'What does grade II mean?',
      );
      expect(a.refused, isFalse);
      expect(a.citations.single.quote, 'Grade II fatty infiltration of liver.');
      expect(a.whatReportSays.join(), isNot(contains('Draft only')));
      expect(a.whatItDoesNotTell.join(), contains('exact fat percentage'));
      expect(a.questionsForClinician, isNotEmpty);
      expect(a.disclaimer, contains('not a diagnosis'));
    });

    test('no reviewed findings → asks for review, no claims', () {
      final a = explainer.answer(
        report: report,
        findings: [f('hepatic_steatosis', 'x', review: 'draft')],
        question: 'Explain this report',
      );
      expect(a.citations, isEmpty);
      expect(a.whatReportSays.single, contains('no reviewed findings'));
    });

    test('explains stage vs grade without inventing values', () {
      final a = explainer.answer(
        report: report,
        findings: [steatosis],
        question: 'What is the difference between stage and grade?',
      );
      expect(a.whatItMeans.first, contains('Stage and grade are different'));
    });
  });
}
