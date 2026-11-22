import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../domain/finding_validator.dart';
import '../domain/scene_mapper.dart';
import '../domain/vocabulary.dart';
import '../generated/protocol.dart';
import 'access.dart';
import 'demo_fixtures.dart';
import 'extraction/extraction_adapter.dart';
import 'report_storage.dart';

/// Orchestrates the report pipeline (PRD 11.1 / 14.1):
/// uploaded → analyzing → needs_review → confirmed → scene_ready,
/// or needs_review → unsupported_text_only.
class ReportService {
  ReportService._();
  static final instance = ReportService._();

  final fixtures = FixtureRepository();
  final validator = const FindingValidator();
  final mapper = const SceneMapper();
  final storage = ServerpodPrivateReportStorage();
  final policy = const UploadPolicy();

  Future<List<MedicalFinding>> findingsFor(Session s, int reportId) =>
      MedicalFinding.db.find(
        s,
        where: (t) => t.reportId.equals(reportId),
        orderBy: (t) => t.id,
      );

  Future<ReportDetail> detail(Session s, MedicalReport r) async {
    final findings = await findingsFor(s, r.id!);
    final hasScene =
        r.processingStatus == 'scene_ready' ||
        r.processingStatus == 'unsupported_text_only';
    return ReportDetail(
      report: r,
      findings: findings,
      scene: hasScene ? mapper.map(report: r, findings: findings) : null,
    );
  }

  /// Computes the scene from reviewed findings and persists it.
  Future<SceneContract> sceneFor(Session s, MedicalReport r) async {
    final findings = await findingsFor(s, r.id!);
    final scene = mapper.map(report: r, findings: findings);
    final state = VisualizationState(
      reportId: r.id!,
      patientId: r.patientId,
      sceneId: scene.sceneId,
      schemaVersion: scene.version,
      organ: scene.organ,
      parametersJson: jsonEncode(scene.parameters),
      evidenceFindingIds: scene.evidenceFindingIds,
      labels: scene.labels,
      warnings: scene.warnings,
      illustrative: scene.illustrative,
      createdAt: DateTime.now().toUtc(),
    );
    await VisualizationState.db.deleteWhere(
      s,
      where: (t) => t.reportId.equals(r.id!),
    );
    await VisualizationState.db.insertRow(s, state);
    return scene;
  }

  /// Creates the synthetic fixture reports assigned to this patient
  /// (idempotent by fixture key) and runs mock extraction on each.
  Future<List<ReportDetail>> loadDemoReports(Session s, Patient p) async {
    final out = <ReportDetail>[];
    if (p.syntheaId == null) return out;
    for (final fx in fixtures.forSyntheaPatient(p.syntheaId!)) {
      var report = await MedicalReport.db.findFirstRow(
        s,
        where: (t) =>
            t.patientId.equals(p.id!) & t.fixtureKey.equals(fx.fixtureKey),
      );
      if (report == null) {
        report = await MedicalReport.db.insertRow(
          s,
          MedicalReport(
            patientId: p.id!,
            ownerId: p.ownerId,
            fixtureKey: fx.fixtureKey,
            title: fx.title,
            reportType: fx.reportType,
            reportDate: fx.reportDate,
            reportDateStatus: fx.reportDate == null ? 'missing' : 'reported',
            uploadedAt: DateTime.now().toUtc(),
            processingStatus: 'analyzing',
            source: 'synthetic_fixture',
            sourceText: fx.text,
            isSynthetic: true,
            consentVersion: 'synthetic-fixture',
          ),
        );
        report = await _extract(
          s,
          report,
          MockExtractionAdapter(fixtures),
          ExtractionInput(
            bytes: utf8.encode(fx.text),
            mimeType: 'text/plain',
            fixtureKey: fx.fixtureKey,
          ),
        );
      }
      out.add(await detail(s, report));
    }
    return out;
  }

  /// Demo report library: pre-generated synthetic reports for this patient
  /// (fixtures assigned to its external ID), newest first.
  Future<List<DemoReportItem>> demoLibrary(Session s, Patient p) async {
    if (p.syntheaId == null) return const [];
    final fxs = fixtures.forSyntheaPatient(p.syntheaId!);
    if (fxs.isEmpty) return const [];
    final added = {
      for (final r in await MedicalReport.db.find(
        s,
        where: (t) =>
            t.patientId.equals(p.id!) &
            t.fixtureKey.inSet({for (final f in fxs) f.fixtureKey}),
      ))
        r.fixtureKey,
    };
    return [
      for (final f in fxs)
        DemoReportItem(
          fixtureKey: f.fixtureKey,
          title: f.title,
          reportType: f.reportType,
          reportDate: f.reportDate,
          added: added.contains(f.fixtureKey),
        ),
    ]..sort(
      (a, b) =>
          (a.reportDate ?? DateTime(0)).compareTo(b.reportDate ?? DateTime(0)),
    );
  }

  /// Demo only: removes the demo-library reports added for a synthetic patient
  /// so the live demo can be rehearsed and run again. Findings, scene state and
  /// assistant messages cascade; no other report is touched.
  Future<int> resetDemoLibrary(Session s, Patient p) async {
    if (!p.isSynthetic || p.syntheaId == null) return 0;
    final keys = {
      for (final f in fixtures.forSyntheaPatient(p.syntheaId!)) f.fixtureKey,
    };
    if (keys.isEmpty) return 0;
    final rows = await MedicalReport.db.find(
      s,
      where: (t) => t.patientId.equals(p.id!) & t.fixtureKey.inSet(keys),
    );
    if (rows.isNotEmpty) await MedicalReport.db.delete(s, rows);
    return rows.length;
  }

  /// Adds one demo-library report as a draft (pre-labelled demo extraction,
  /// no AI). Idempotent per fixture.
  Future<ReportDetail> addDemoReport(
    Session s,
    Patient p,
    String fixtureKey,
  ) async {
    final fx = fixtures.byKey(fixtureKey);
    if (fx == null || fx.assignedSyntheaPatientId != p.syntheaId) {
      throw notFound('Demo report');
    }
    final existing = await MedicalReport.db.findFirstRow(
      s,
      where: (t) => t.patientId.equals(p.id!) & t.fixtureKey.equals(fixtureKey),
    );
    if (existing != null) return detail(s, existing);
    var report = await MedicalReport.db.insertRow(
      s,
      MedicalReport(
        patientId: p.id!,
        ownerId: p.ownerId,
        fixtureKey: fx.fixtureKey,
        title: fx.title,
        reportType: fx.reportType,
        reportDate: fx.reportDate,
        reportDateStatus: fx.reportDate == null ? 'missing' : 'reported',
        uploadedAt: DateTime.now().toUtc(),
        processingStatus: 'analyzing',
        source: 'synthetic_fixture',
        sourceText: fx.text,
        isSynthetic: true,
        consentVersion: 'synthetic-fixture',
      ),
    );
    report = await _extract(
      s,
      report,
      MockExtractionAdapter(fixtures),
      ExtractionInput(
        bytes: utf8.encode(fx.text),
        mimeType: 'text/plain',
        fixtureKey: fx.fixtureKey,
      ),
    );
    return detail(s, report);
  }

  /// Issues a private, size-pinned upload authorization.
  Future<UploadTarget> createUploadTarget(
    Session s,
    Patient p,
    String mimeType,
    int sizeBytes,
  ) async {
    final err = policy.validateDeclared(
      mimeType: mimeType,
      sizeBytes: sizeBytes,
    );
    if (err != null) {
      throw MediverseException(code: 'invalid_upload', message: err);
    }
    final path = storage.newPath(
      ownerId: ownerIdFor(s),
      patientId: p.id!,
      ext: UploadPolicy.allowedMimeTypes[mimeType]!,
    );
    final description = await storage.createUploadDescription(
      s,
      path,
      sizeBytes,
    );
    return UploadTarget(
      uploadDescription: description,
      storagePath: path,
      maxBytes: policy.maxBytes,
    );
  }

  /// Verifies the upload, checks content, and records the report.
  Future<MedicalReport> finalizeUpload(
    Session s,
    Patient p,
    String storagePath,
    String mimeType,
    DateTime? reportDate,
    String consentVersion,
  ) async {
    if (consentVersion != currentConsentVersion) {
      throw MediverseException(
        code: 'consent_required',
        message: 'Accept the current AI-processing notice before uploading.',
      );
    }
    final prefix = storage.ownerPrefix(ownerIdFor(s), p.id!);
    if (!storagePath.startsWith(prefix) || storagePath.contains('..')) {
      throw MediverseException(
        code: 'invalid_upload',
        message: 'Upload path does not belong to this patient.',
      );
    }
    if (!UploadPolicy.allowedMimeTypes.containsKey(mimeType)) {
      throw MediverseException(
        code: 'invalid_upload',
        message: 'Unsupported file type.',
      );
    }
    if (!await storage.verifyUpload(s, storagePath)) {
      throw MediverseException(
        code: 'invalid_upload',
        message: 'Upload could not be verified.',
      );
    }
    final bytes = await storage.read(s, storagePath);
    final err = policy.validateContent(bytes, mimeType);
    if (err != null) {
      await storage.delete(s, storagePath);
      throw MediverseException(code: 'invalid_upload', message: err);
    }
    return MedicalReport.db.insertRow(
      s,
      MedicalReport(
        patientId: p.id!,
        ownerId: ownerIdFor(s),
        title: 'Uploaded report',
        reportType: 'unknown',
        reportDate: reportDate,
        reportDateStatus: reportDate == null ? 'missing' : 'reported',
        uploadedAt: DateTime.now().toUtc(),
        storagePath: storagePath,
        mimeType: mimeType,
        fileSizeBytes: bytes.length,
        sha256: sha256.convert(bytes).toString(),
        processingStatus: 'uploaded',
        source: 'upload',
        // The user attests in the consent notice that the file is synthetic
        // or de-identified.
        isSynthetic: true,
        consentVersion: consentVersion,
      ),
    );
  }

  /// Runs the configured adapter (mock unless a Gemini key is configured).
  Future<ReportDetail> analyze(Session s, MedicalReport r) async {
    if (r.storagePath == null || r.mimeType == null) {
      throw MediverseException(
        code: 'unsupported',
        message: 'Report has no stored file to analyze.',
      );
    }
    final bytes = await storage.read(s, r.storagePath!);
    final updated = await _extract(
      s,
      r,
      selectExtractionAdapter(fixtures),
      ExtractionInput(bytes: bytes, mimeType: r.mimeType!),
    );
    return detail(s, updated);
  }

  Future<MedicalReport> _extract(
    Session s,
    MedicalReport r,
    ExtractionAdapter adapter,
    ExtractionInput input,
  ) async {
    r.processingStatus = 'analyzing';
    await MedicalReport.db.updateRow(s, r);

    final result = await adapter.extract(input);
    final sourceText = result.sourceText ?? r.sourceText;
    var findings = validator.validate(
      reportId: r.id!,
      drafts: result.findings,
      sourceText: sourceText,
    );
    if (result.unsupported || findings.isEmpty) {
      findings = [
        MedicalFinding(
          reportId: r.id!,
          findingKey: 'u1',
          category: Categories.unsupported,
          findingCode: 'unknown',
          diagnosticStatus: 'not_specified',
          evidenceQuote: '',
          quoteVerified: false,
          reviewStatus: 'draft',
          editedFields: const [],
          warnings: [
            ...result.warnings,
            if (!result.warnings.any(
              (w) => w.contains('No supported 3D depiction'),
            ))
              'No supported 3D depiction.',
          ],
        ),
      ];
    } else if (result.warnings.isNotEmpty) {
      findings.first.warnings = [
        ...?findings.first.warnings,
        ...result.warnings,
      ];
    }

    await MedicalFinding.db.deleteWhere(
      s,
      where: (t) => t.reportId.equals(r.id!),
    );
    await MedicalFinding.db.insert(s, findings);

    if (r.reportDate == null && result.reportDate != null) {
      r.reportDate = result.reportDate;
      r.reportDateStatus = 'reported';
    }
    if (r.reportType == 'unknown' && result.reportType != null) {
      r.reportType = result.reportType!;
    }
    r.extractionAdapter = result.adapter;
    r.extractionVersion = result.version;
    r.sourceText = sourceText;
    r.processingStatus = result.unsupported
        ? 'unsupported_text_only'
        : 'needs_review';
    return MedicalReport.db.updateRow(s, r);
  }

  /// Applies review decisions. Persisted only on explicit user action.
  Future<ReportDetail> review(
    Session s,
    MedicalReport r,
    List<FindingReview> reviews,
  ) async {
    final findings = {for (final f in await findingsFor(s, r.id!)) f.id!: f};
    for (final rv in reviews) {
      final f = findings[rv.findingId];
      if (f == null) {
        throw MediverseException(
          code: 'invalid_review',
          message: 'Finding ${rv.findingId} is not part of this report.',
        );
      }
      switch (rv.action) {
        case 'confirm':
          if (f.reviewStatus != 'edited') f.reviewStatus = 'confirmed';
        case 'unverified':
          f.reviewStatus = 'unverified';
        case 'reject':
          f.reviewStatus = 'rejected';
        case 'edit':
          final edited = <String>{...?f.editedFields};
          if (rv.reportedGrade != null && rv.reportedGrade != f.reportedGrade) {
            f.reportedGrade = f.findingCode == 'hepatic_steatosis'
                ? (normalizeGrade(rv.reportedGrade) ?? rv.reportedGrade)
                : rv.reportedGrade;
            edited.add('reportedGrade');
          }
          if (rv.valueNumeric != null && rv.valueNumeric != f.valueNumeric) {
            f.valueNumeric = rv.valueNumeric;
            edited.add('valueNumeric');
          }
          if (rv.unit != null && rv.unit != f.unit) {
            final allowed = findingCodeUnits[f.findingCode] ?? const <String>{};
            if (!allowed.contains(rv.unit)) {
              throw MediverseException(
                code: 'invalid_review',
                message: 'Unit "${rv.unit}" not allowed for ${f.findingCode}.',
              );
            }
            f.unit = rv.unit;
            edited.add('unit');
          }
          f.editedFields = edited.toList();
          f.reviewStatus = 'edited';
        default:
          throw MediverseException(
            code: 'invalid_review',
            message: 'Unknown action "${rv.action}".',
          );
      }
      await MedicalFinding.db.updateRow(s, f);
    }

    final all = findings.values.toList();
    final pending = all.any((f) => f.reviewStatus == 'draft');
    if (!pending) {
      final anyActive = all.any(
        (f) =>
            activatingReviewStatuses.contains(f.reviewStatus) &&
            f.findingCode != 'unknown',
      );
      r.processingStatus = anyActive ? 'scene_ready' : 'unsupported_text_only';
      r = await MedicalReport.db.updateRow(s, r);
      await sceneFor(s, r);
    }
    return detail(s, r);
  }
}
