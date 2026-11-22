import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/access.dart';
import '../services/body_state_service.dart';

/// Layered body state (all reviewed reports; past vs current) and organ
/// measurement trends for the Body tab.
class BodyEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<BodyState> getBodyState(Session session, int patientId) async =>
      const BodyStateService().bodyState(
        session,
        await requirePatient(session, patientId),
      );

  Future<List<OrganTrend>> getOrganTrends(
    Session session,
    int patientId,
  ) async => const BodyStateService().organTrends(
    session,
    await requirePatient(session, patientId),
  );
}
