import 'dart:io';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/access.dart';

/// Patient profile and chronological observation history.
class PatientEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Patients owned by the caller.
  Future<List<Patient>> listPatients(Session session) {
    final owner = ownerIdFor(session);
    return Patient.db.find(
      session,
      // Synthea patients (v1) are hidden unless MEDIVERSE_SHOW_SYNTHEA=1.
      where: (t) => Platform.environment['MEDIVERSE_SHOW_SYNTHEA'] == '1'
          ? t.ownerId.equals(owner)
          : t.ownerId.equals(owner) & t.dataSource.notEquals('synthea_csv'),
      // Generated IDs sort hero patients (GEN-0001…) first.
      orderBy: (t) => t.syntheaId,
    );
  }

  /// Profile + observations (oldest first) + conditions + reports.
  Future<PatientHistory> getPatientHistory(
    Session session,
    int patientId,
  ) async {
    final patient = await requirePatient(session, patientId);
    final observations = await ClinicalObservation.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderByList: (t) => [t.observedAt.asc(), t.code.asc()],
    );
    final conditions = await PatientCondition.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.startDate,
    );
    final reports = await MedicalReport.db.find(
      session,
      where: (t) =>
          t.patientId.equals(patientId) & t.ownerId.equals(ownerIdFor(session)),
      orderBy: (t) => t.reportDate,
    );
    return PatientHistory(
      patient: patient,
      observations: observations,
      conditions: conditions,
      reports: reports,
      dataNotice: patient.dataSource == 'synthea_csv'
          ? 'Synthetic Synthea data (fictional patient). Observations are laboratory '
                'and vital-sign rows from observations.csv, not imaging or pathology reports.'
          : 'TEMPORARY TEST FIXTURE: the Synthea subset was not found. Values are placeholders.',
    );
  }
}
