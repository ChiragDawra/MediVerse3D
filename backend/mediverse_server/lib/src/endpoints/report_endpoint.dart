import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/access.dart';
import '../services/report_service.dart';

/// Report ingestion, extraction drafts and user review (PRD F1, section 14).
class ReportEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  ReportService get _svc => ReportService.instance;

  /// Creates (idempotently) the synthetic demo reports assigned to a patient.
  Future<List<ReportDetail>> loadDemoReports(
    Session session,
    int patientId,
  ) async {
    final p = await requirePatient(session, patientId);
    return _svc.loadDemoReports(session, p);
  }

  Future<List<MedicalReport>> listReports(
    Session session,
    int patientId,
  ) async {
    await requirePatient(session, patientId);
    return MedicalReport.db.find(
      session,
      where: (t) =>
          t.patientId.equals(patientId) & t.ownerId.equals(ownerIdFor(session)),
      orderBy: (t) => t.reportDate,
    );
  }

  Future<ReportDetail> getReport(Session session, int reportId) async =>
      _svc.detail(session, await requireReport(session, reportId));

  /// Pre-generated synthetic reports that can be added live (demo).
  Future<List<DemoReportItem>> listDemoLibrary(
    Session session,
    int patientId,
  ) async =>
      _svc.demoLibrary(session, await requirePatient(session, patientId));

  /// Adds a demo-library report as a draft for review.
  Future<ReportDetail> addDemoReport(
    Session session,
    int patientId,
    String fixtureKey,
  ) async => _svc.addDemoReport(
    session,
    await requirePatient(session, patientId),
    fixtureKey,
  );

  /// Demo only: removes the demo-library reports added for a synthetic
  /// patient (owner-checked) so the live demo can be run again.
  Future<int> resetDemoLibrary(Session session, int patientId) async =>
      _svc.resetDemoLibrary(session, await requirePatient(session, patientId));

  /// Step 1 of upload: validate type/size and get a private upload target.
  Future<UploadTarget> createUploadTarget(
    Session session,
    int patientId,
    String mimeType,
    int sizeBytes,
  ) async {
    final p = await requirePatient(session, patientId);
    return _svc.createUploadTarget(session, p, mimeType, sizeBytes);
  }

  /// Step 2: verify the upload and record the report (status `uploaded`).
  /// [reportDate] is the clinical date written on the report, if known.
  Future<MedicalReport> finalizeUpload(
    Session session,
    int patientId,
    String storagePath,
    String mimeType,
    DateTime? reportDate,
    String consentVersion,
  ) async {
    final p = await requirePatient(session, patientId);
    return _svc.finalizeUpload(
      session,
      p,
      storagePath,
      mimeType,
      reportDate,
      consentVersion,
    );
  }

  /// Step 3: run extraction + validation; result is a draft for review.
  Future<ReportDetail> analyzeReport(Session session, int reportId) async =>
      _svc.analyze(session, await requireReport(session, reportId));

  /// Applies explicit user review decisions to draft findings.
  Future<ReportDetail> reviewFindings(
    Session session,
    int reportId,
    List<FindingReview> reviews,
  ) async =>
      _svc.review(session, await requireReport(session, reportId), reviews);

  /// Deletes a report, its findings, scene state and stored file.
  Future<bool> deleteReport(Session session, int reportId) async {
    final r = await requireReport(session, reportId);
    if (r.storagePath != null) {
      try {
        await _svc.storage.delete(session, r.storagePath!);
      } catch (_) {
        // File may already be gone; the record is still removed.
      }
    }
    await MedicalReport.db.deleteRow(session, r);
    return true;
  }
}
