import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/access.dart';
import '../services/report_service.dart';

/// Converts reviewed findings into an allowlisted scene contract v1.
class SceneEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<SceneContract> getSceneConfig(Session session, int reportId) async {
    final r = await requireReport(session, reportId);
    return ReportService.instance.sceneFor(session, r);
  }
}
