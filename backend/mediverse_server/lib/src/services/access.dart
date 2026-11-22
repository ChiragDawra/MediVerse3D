import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Owner of the seeded synthetic patients (see `demo_auth.dart`).
const demoOwnerId = 'demo-user';

/// The signed-in identity. All endpoints set `requireLogin`, so this only
/// throws if an endpoint forgets to.
String ownerIdFor(Session session) {
  final id = session.authenticated?.userIdentifier;
  if (id == null) {
    throw MediverseException(
      code: 'unauthenticated',
      message: 'Sign in first.',
    );
  }
  return id;
}

/// Current version of the AI-processing notice shown before upload.
const currentConsentVersion = 'ai-notice-v1';

MediverseException notFound(String what) =>
    MediverseException(code: 'not_found', message: '$what not found.');

/// Loads a patient only if it belongs to the caller.
Future<Patient> requirePatient(Session session, int patientId) async {
  final owner = ownerIdFor(session);
  final p = await Patient.db.findFirstRow(
    session,
    where: (t) => t.id.equals(patientId) & t.ownerId.equals(owner),
  );
  if (p == null) throw notFound('Patient');
  return p;
}

/// Loads a report only if it belongs to the caller.
Future<MedicalReport> requireReport(Session session, int reportId) async {
  final owner = ownerIdFor(session);
  final r = await MedicalReport.db.findFirstRow(
    session,
    where: (t) => t.id.equals(reportId) & t.ownerId.equals(owner),
  );
  if (r == null) throw notFound('Report');
  return r;
}
