import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/access.dart';

/// Personal details and measurements (profile sheet). Never alters 3D anatomy.
class ProfileEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<PatientProfile> getProfile(Session session, int patientId) async {
    final p = await requirePatient(session, patientId);
    final existing = await PatientProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(p.id!),
    );
    if (existing != null) return existing;
    return PatientProfile.db.insertRow(
      session,
      PatientProfile(
        patientId: p.id!,
        ownerId: p.ownerId,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<PatientProfile> updateProfile(
    Session session,
    PatientProfile profile,
  ) async {
    final current = await getProfile(session, profile.patientId);
    String? clean(String? s, int max) {
      final t = s?.trim();
      if (t == null || t.isEmpty) return null;
      return t.length > max ? t.substring(0, max) : t;
    }

    final h = profile.heightCm, w = profile.weightKg;
    if (h != null && (h < 40 || h > 250)) {
      throw MediverseException(
        code: 'invalid_profile',
        message: 'Height must be 40–250 cm.',
      );
    }
    if (w != null && (w < 2 || w > 400)) {
      throw MediverseException(
        code: 'invalid_profile',
        message: 'Weight must be 2–400 kg.',
      );
    }
    current
      ..heightCm = h
      ..weightKg = w
      ..bloodGroup = clean(profile.bloodGroup, 4)
      ..conditions = clean(profile.conditions, 500)
      ..allergies = clean(profile.allergies, 500)
      ..updatedAt = DateTime.now().toUtc();
    return PatientProfile.db.updateRow(session, current);
  }
}
