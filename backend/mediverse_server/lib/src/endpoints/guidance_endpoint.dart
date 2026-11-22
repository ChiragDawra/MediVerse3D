import 'package:serverpod/serverpod.dart';

import '../domain/report_comparator.dart';
import '../generated/protocol.dart';
import '../services/access.dart';
import '../services/explainer.dart';
import '../services/report_service.dart';

/// Grounded educational explainer (PRD F4). Uses only the caller's selected
/// report, its reviewed findings and the previous comparable report.
class GuidanceEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  static const maxQuestionLength = 500;

  Future<GuidanceAnswer> askAboutReport(
    Session session,
    int reportId,
    String question,
  ) async {
    final q = question.trim();
    if (q.isEmpty || q.length > maxQuestionLength) {
      throw MediverseException(
        code: 'invalid_question',
        message: 'Ask a question of 1–$maxQuestionLength characters.',
      );
    }
    final report = await requireReport(session, reportId);
    final svc = ReportService.instance;
    final current = await svc.detail(session, report);

    // Previous reviewed report of the same type, for "what changed" questions.
    final owner = ownerIdFor(session);
    final candidates = await MedicalReport.db.find(
      session,
      where: (t) =>
          t.patientId.equals(report.patientId) &
          t.ownerId.equals(owner) &
          t.reportType.equals(report.reportType) &
          t.processingStatus.equals('scene_ready') &
          t.id.notEquals(report.id!),
    );
    final when = report.reportDate ?? report.uploadedAt;
    final earlier =
        candidates
            .where((r) => (r.reportDate ?? r.uploadedAt).isBefore(when))
            .toList()
          ..sort(
            (a, b) => (a.reportDate ?? a.uploadedAt).compareTo(
              b.reportDate ?? b.uploadedAt,
            ),
          );
    var history = <ComparisonItem>[];
    String? previousDate;
    if (earlier.isNotEmpty) {
      final prev = await svc.detail(session, earlier.last);
      history = const ReportComparator().compare(prev, current);
      previousDate = prev.report.reportDate?.toIso8601String().substring(0, 10);
    }

    final answer = const ExplainerService().answer(
      report: report,
      findings: current.findings,
      question: q,
      history: history,
      previousReportDate: previousDate,
    );

    final now = DateTime.now().toUtc();
    await GuidanceMessage.db.insert(session, [
      GuidanceMessage(
        ownerId: owner,
        reportId: report.id!,
        role: 'user',
        text: q,
        findingKeys: const [],
        createdAt: now,
      ),
      GuidanceMessage(
        ownerId: owner,
        reportId: report.id!,
        role: 'assistant',
        text: answer.refused
            ? answer.boundary!
            : [...answer.whatReportSays, ...answer.whatItMeans].join('\n'),
        findingKeys: [for (final c in answer.citations) c.findingKey],
        createdAt: now,
      ),
    ]);
    return answer;
  }

  /// Previous turns for a report (oldest first).
  Future<List<GuidanceMessage>> getConversation(
    Session session,
    int reportId,
  ) async {
    await requireReport(session, reportId);
    return GuidanceMessage.db.find(
      session,
      where: (t) =>
          t.reportId.equals(reportId) & t.ownerId.equals(ownerIdFor(session)),
      orderBy: (t) => t.id,
    );
  }
}
