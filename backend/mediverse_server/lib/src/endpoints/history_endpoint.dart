import 'package:serverpod/serverpod.dart';

import '../domain/report_comparator.dart';
import '../generated/protocol.dart';
import '../services/access.dart';
import '../services/report_service.dart';

/// Report timeline and compatible-only comparison (PRD F3, section 15).
class HistoryEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  ReportService get _svc => ReportService.instance;

  /// Reports sorted by clinical report date; reports without a stated date
  /// sort by upload date (and are labeled as such in the UI).
  Future<List<ReportDetail>> getTimeline(Session session, int patientId) async {
    await requirePatient(session, patientId);
    final reports = await MedicalReport.db.find(
      session,
      where: (t) =>
          t.patientId.equals(patientId) & t.ownerId.equals(ownerIdFor(session)),
    );
    reports.sort(
      (a, b) => (a.reportDate ?? a.uploadedAt).compareTo(
        b.reportDate ?? b.uploadedAt,
      ),
    );
    return [for (final r in reports) await _svc.detail(session, r)];
  }

  /// Compares two reports of the same patient, older first.
  Future<ReportComparison> compareReports(
    Session session,
    int reportIdA,
    int reportIdB,
  ) async {
    var a = await requireReport(session, reportIdA);
    var b = await requireReport(session, reportIdB);
    if (a.patientId != b.patientId) {
      throw MediverseException(
        code: 'invalid_review',
        message: 'Reports belong to different patients.',
      );
    }
    if ((a.reportDate ?? a.uploadedAt).isAfter(b.reportDate ?? b.uploadedAt)) {
      (a, b) = (b, a);
    }
    final older = await _svc.detail(session, a);
    final newer = await _svc.detail(session, b);
    return ReportComparison(
      older: older,
      newer: newer,
      items: const ReportComparator().compare(older, newer),
      notice: ReportComparator.notice,
    );
  }
}
