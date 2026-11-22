import 'dart:typed_data';

import 'package:mediverse_server/src/domain/finding_validator.dart';
import 'package:mediverse_server/src/domain/report_comparator.dart';
import 'package:mediverse_server/src/domain/scene_mapper.dart';
import 'package:mediverse_server/src/domain/vocabulary.dart';
import 'package:mediverse_server/src/generated/protocol.dart';
import 'package:mediverse_server/src/services/demo_fixtures.dart';
import 'package:mediverse_server/src/services/extraction/extraction_adapter.dart';
import 'package:mediverse_server/src/services/project_paths.dart';
import 'package:mediverse_server/src/services/report_storage.dart';
import 'package:test/test.dart';

MedicalReport report({
  int id = 1,
  String type = 'ultrasound',
  DateTime? date,
}) => MedicalReport(
  id: id,
  patientId: 7,
  ownerId: 'demo-user',
  title: 't',
  reportType: type,
  reportDate: date ?? DateTime.utc(2025, 1, 1),
  reportDateStatus: 'reported',
  uploadedAt: DateTime.utc(2025, 1, 2),
  processingStatus: 'needs_review',
  source: 'synthetic_fixture',
  isSynthetic: true,
);

MedicalFinding finding({
  int id = 1,
  String category = 'liver',
  required String code,
  String status = 'reported',
  String review = 'confirmed',
  String? grade,
  String? stage,
  double? value,
  String? unit,
  String? method,
  String? organ,
  String? laterality,
  String? site,
  String quote = 'quoted text',
}) => MedicalFinding(
  id: id,
  reportId: 1,
  findingKey: 'f$id',
  category: category,
  organ: organ,
  findingCode: code,
  diagnosticStatus: status,
  laterality: laterality,
  siteDescription: site,
  reportedGrade: grade,
  reportedStage: stage,
  valueNumeric: value,
  unit: unit,
  method: method,
  evidenceQuote: quote,
  quoteVerified: true,
  reviewStatus: review,
);

void main() {
  const mapper = SceneMapper();

  group('SceneMapper safety rules', () {
    test('ALT/AST alone never produce a fatty-liver grade or damage scene', () {
      final scene = mapper.map(
        report: report(type: 'lab_panel'),
        findings: [
          finding(
            id: 1,
            code: 'alt_level',
            value: 96,
            unit: 'U/L',
            method: 'lab_panel',
          ),
          finding(
            id: 2,
            code: 'ast_level',
            value: 71,
            unit: 'U/L',
            method: 'lab_panel',
          ),
        ],
      );
      expect(scene.sceneId, SceneIds.liverNeutral);
      expect(scene.parameters.containsKey('reportedGrade'), isFalse);
      expect(scene.warnings.join(' '), contains('no structural liver change'));
    });

    test('steatosis grade without imaging source is refused', () {
      final scene = mapper.map(
        report: report(type: 'lab_panel'),
        findings: [
          finding(code: 'hepatic_steatosis', grade: 'II', method: 'lab_panel'),
        ],
      );
      expect(scene.sceneId, isNot(SceneIds.liverSteatosis));
      expect(scene.sceneId, SceneIds.liverNeutral);
    });

    test(
      'reviewed ultrasound steatosis maps to educational steatosis scene',
      () {
        final scene = mapper.map(
          report: report(),
          findings: [
            finding(
              code: 'hepatic_steatosis',
              grade: 'II',
              method: 'ultrasound',
            ),
          ],
        );
        expect(scene.sceneId, SceneIds.liverSteatosis);
        expect(scene.parameters['reportedGrade'], 'II');
        expect(scene.illustrative, isTrue);
        expect(scene.evidenceFindingIds, ['finding-1']);
      },
    );

    test('draft findings never activate disease overlays', () {
      final scene = mapper.map(
        report: report(),
        findings: [
          finding(code: 'hepatic_steatosis', grade: 'II', review: 'draft'),
        ],
      );
      expect(scene.sceneId, SceneIds.bodyOverview);
    });

    test(
      'confirmed finding without evidence quote does not activate overlay',
      () {
        final scene = mapper.map(
          report: report(),
          findings: [
            finding(code: 'hepatic_steatosis', grade: 'II', quote: ' '),
          ],
        );
        expect(scene.sceneId, SceneIds.bodyOverview);
      },
    );

    test('unsupported-only report maps to text-only scene', () {
      final scene = mapper.map(
        report: report(type: 'unknown'),
        findings: [
          finding(
            category: 'unsupported',
            code: 'unknown',
            review: 'draft',
            quote: '',
          ),
        ],
      );
      expect(scene.sceneId, SceneIds.unsupportedTextOnly);
    });

    test('EF alone never produces coronary stenosis', () {
      final scene = mapper.map(
        report: report(type: 'echocardiogram'),
        findings: [
          finding(
            category: 'heart',
            code: 'lvef',
            value: 40,
            unit: '%',
            method: 'echocardiogram',
          ),
        ],
      );
      expect(scene.sceneId, SceneIds.heartEf);
      expect(scene.parameters['reportedEfPercent'], '40');
    });

    test('cancer stage without documented site gives no marker', () {
      final scene = mapper.map(
        report: report(type: 'pathology'),
        findings: [
          finding(
            category: 'cancer',
            code: 'cancer_primary_site',
            stage: 'IV',
            quote: 'Stage IV',
          ),
        ],
      );
      expect(scene.sceneId, SceneIds.unsupportedTextOnly);
      expect(scene.parameters, isEmpty);
    });

    test('lateral cancer anchor requires documented laterality', () {
      final noSide = mapper.map(
        report: report(type: 'pathology'),
        findings: [
          finding(
            category: 'cancer',
            code: 'cancer_primary_site',
            organ: 'breast',
            status: 'confirmed',
          ),
        ],
      );
      expect(noSide.sceneId, SceneIds.unsupportedTextOnly);
      final left = mapper.map(
        report: report(type: 'pathology'),
        findings: [
          finding(
            category: 'cancer',
            code: 'cancer_primary_site',
            organ: 'breast',
            laterality: 'left',
            status: 'confirmed',
          ),
        ],
      );
      expect(left.sceneId, SceneIds.cancerPrimary);
      expect(left.parameters['anchor'], 'left_breast');
      expect(left.parameters.containsKey('secondaryAnchors'), isFalse);
    });
  });

  group('FindingValidator', () {
    const validator = FindingValidator();
    test('flags quotes not present in the source text', () {
      final out = validator.validate(
        reportId: 1,
        sourceText: 'Grade I fatty infiltration of liver.',
        drafts: [
          DraftFinding(
            findingKey: 'f1',
            category: 'liver',
            findingCode: 'hepatic_steatosis',
            diagnosticStatus: 'reported',
            evidenceQuote: 'Grade III fatty infiltration',
            reportedGrade: '3',
          ),
        ],
      );
      expect(out.single.quoteVerified, isFalse);
      expect(out.single.reportedGrade, 'III');
      expect(out.single.warnings!.join(), contains('not found verbatim'));
    });

    test('drops a stage that the quote does not state', () {
      final out = validator.validate(
        reportId: 1,
        drafts: [
          DraftFinding(
            findingKey: 'f1',
            category: 'cancer',
            findingCode: 'cancer_primary_site',
            diagnosticStatus: 'confirmed',
            evidenceQuote: 'Invasive carcinoma of the left breast.',
            reportedStage: 'IV',
          ),
        ],
      );
      expect(out.single.reportedStage, isNull);
    });

    test('rejects wrong units and unknown codes', () {
      final out = validator.validate(
        reportId: 1,
        drafts: [
          DraftFinding(
            findingKey: 'f1',
            category: 'heart',
            findingCode: 'lvef',
            diagnosticStatus: 'reported',
            evidenceQuote: 'EF 40',
            valueNumeric: 40,
            unit: 'mm',
          ),
          DraftFinding(
            findingKey: 'f2',
            category: 'liver',
            findingCode: 'liver_corrosion',
            diagnosticStatus: 'reported',
            evidenceQuote: 'x',
          ),
        ],
      );
      expect(out[0].warnings!.join(), contains('not accepted'));
      expect(out[1].findingCode, 'unknown');
      expect(out[1].category, 'unsupported');
    });
  });

  group('ReportComparator', () {
    const comparator = ReportComparator();
    ReportDetail detail(MedicalReport r, List<MedicalFinding> f) =>
        ReportDetail(report: r, findings: f);

    test(
      'grade I → II is "different reported descriptions", span is increased',
      () {
        final older = detail(report(id: 1, date: DateTime.utc(2024, 3, 12)), [
          finding(
            id: 1,
            code: 'hepatic_steatosis',
            grade: 'I',
            method: 'ultrasound',
          ),
          finding(
            id: 2,
            code: 'liver_span',
            value: 15.2,
            unit: 'cm',
            method: 'ultrasound',
          ),
        ]);
        final newer = detail(report(id: 2, date: DateTime.utc(2025, 2, 18)), [
          finding(
            id: 3,
            code: 'hepatic_steatosis',
            grade: 'II',
            method: 'ultrasound',
          ),
          finding(
            id: 4,
            code: 'liver_span',
            value: 160,
            unit: 'mm',
            method: 'ultrasound',
          ),
        ]);
        final items = {
          for (final i in comparator.compare(older, newer)) i.findingCode: i,
        };
        expect(
          items['hepatic_steatosis']!.status,
          'different_reported_descriptions',
        );
        expect(items['liver_span']!.status, 'increased');
        for (final i in items.values) {
          expect(i.note.toLowerCase(), isNot(contains('worse')));
          expect(i.note.toLowerCase(), isNot(contains('better')));
        }
      },
    );

    test('different methods are not comparable; drafts are excluded', () {
      final older = detail(
        report(id: 1, type: 'echocardiogram', date: DateTime.utc(2019, 2, 15)),
        [
          finding(
            id: 1,
            category: 'heart',
            code: 'lvef',
            value: 40,
            unit: '%',
            method: 'echocardiogram',
          ),
        ],
      );
      final newer = detail(
        report(id: 2, type: 'mri', date: DateTime.utc(2020, 1, 20)),
        [
          finding(
            id: 2,
            category: 'heart',
            code: 'lvef',
            value: 45,
            unit: '%',
            method: 'mri',
          ),
          finding(
            id: 3,
            category: 'heart',
            code: 'cardiomegaly',
            review: 'draft',
          ),
        ],
      );
      final items = comparator.compare(older, newer);
      expect(items.single.status, 'not_comparable');
    });
  });

  group('UploadPolicy', () {
    const policy = UploadPolicy();
    test('accepts only PDF/JPG/PNG within the size limit', () {
      expect(
        policy.validateDeclared(mimeType: 'application/pdf', sizeBytes: 1000),
        isNull,
      );
      expect(
        policy.validateDeclared(mimeType: 'text/html', sizeBytes: 1000),
        isNotNull,
      );
      expect(
        policy.validateDeclared(
          mimeType: 'image/png',
          sizeBytes: 11 * 1024 * 1024,
        ),
        isNotNull,
      );
    });
    test('checks magic bytes', () {
      final pdf = Uint8List.fromList('%PDF-1.4 ...'.codeUnits);
      expect(policy.validateContent(pdf, 'application/pdf'), isNull);
      expect(policy.validateContent(pdf, 'image/png'), isNotNull);
    });
  });

  group('Synthetic fixtures through the pipeline', () {
    setUpAll(() => ProjectPaths.instance);
    test(
      'every fixture validates with verified quotes and maps to an allowed scene',
      () async {
        final repo = FixtureRepository();
        final adapter = MockExtractionAdapter(repo);
        expect(repo.all(), isNotEmpty);
        for (final fx in repo.all()) {
          final result = await adapter.extract(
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
          expect(
            findings.every((f) => f.quoteVerified),
            isTrue,
            reason: fx.fixtureKey,
          );
          for (final f in findings) {
            f.reviewStatus = 'confirmed';
          }
          final scene = mapper.map(
            report: report(type: fx.reportType, date: fx.reportDate),
            findings: findings,
          );
          expect(SceneIds.all, contains(scene.sceneId));
          if (fx.fixtureKey == 'demo_liver_labs_2025') {
            expect(scene.sceneId, SceneIds.liverNeutral);
          }
        }
      },
    );

    test(
      'unknown upload bytes are not "extracted" by the mock adapter',
      () async {
        final result = await MockExtractionAdapter(FixtureRepository()).extract(
          ExtractionInput(
            bytes: Uint8List.fromList([1, 2, 3]),
            mimeType: 'application/pdf',
          ),
        );
        expect(result.unsupported, isTrue);
        expect(result.findings, isEmpty);
      },
    );
  });
}
