/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:mediverse_client/src/protocol/protocol.dart' as _imw1p0tc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'clinical_observation.dart' as _ij3minqe;
import 'medical_report.dart' as _ij2xcwyg;
import 'patient.dart' as _ius4lr2t;
import 'patient_condition.dart' as _i34amkqw;

/// Patient profile plus chronological (oldest first) observation history.
abstract class PatientHistory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientHistory._({
    required this.patient,
    required this.observations,
    required this.conditions,
    required this.reports,
    required this.dataNotice,
  });

  factory PatientHistory({
    required _ius4lr2t.Patient patient,
    required List<_ij3minqe.ClinicalObservation> observations,
    required List<_i34amkqw.PatientCondition> conditions,
    required List<_ij2xcwyg.MedicalReport> reports,
    required String dataNotice,
  }) = _PatientHistoryImpl;

  factory PatientHistory.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientHistory(
      patient: _imw1p0tc.Protocol().deserialize<_ius4lr2t.Patient>(
        jsonSerialization['patient'],
      ),
      observations: _imw1p0tc.Protocol()
          .deserialize<List<_ij3minqe.ClinicalObservation>>(
            jsonSerialization['observations'],
          ),
      conditions: _imw1p0tc.Protocol()
          .deserialize<List<_i34amkqw.PatientCondition>>(
            jsonSerialization['conditions'],
          ),
      reports: _imw1p0tc.Protocol().deserialize<List<_ij2xcwyg.MedicalReport>>(
        jsonSerialization['reports'],
      ),
      dataNotice: jsonSerialization['dataNotice'] as String,
    );
  }

  _ius4lr2t.Patient patient;

  List<_ij3minqe.ClinicalObservation> observations;

  List<_i34amkqw.PatientCondition> conditions;

  List<_ij2xcwyg.MedicalReport> reports;

  String dataNotice;

  /// Returns a shallow copy of this [PatientHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientHistory copyWith({
    _ius4lr2t.Patient? patient,
    List<_ij3minqe.ClinicalObservation>? observations,
    List<_i34amkqw.PatientCondition>? conditions,
    List<_ij2xcwyg.MedicalReport>? reports,
    String? dataNotice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientHistory',
      'patient': patient.toJson(),
      'observations': observations.toJson(valueToJson: (v) => v.toJson()),
      'conditions': conditions.toJson(valueToJson: (v) => v.toJson()),
      'reports': reports.toJson(valueToJson: (v) => v.toJson()),
      'dataNotice': dataNotice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientHistory',
      'patient': patient.toJsonForProtocol(),
      'observations': observations.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'conditions': conditions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'reports': reports.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'dataNotice': dataNotice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PatientHistoryImpl extends PatientHistory {
  _PatientHistoryImpl({
    required _ius4lr2t.Patient patient,
    required List<_ij3minqe.ClinicalObservation> observations,
    required List<_i34amkqw.PatientCondition> conditions,
    required List<_ij2xcwyg.MedicalReport> reports,
    required String dataNotice,
  }) : super._(
         patient: patient,
         observations: observations,
         conditions: conditions,
         reports: reports,
         dataNotice: dataNotice,
       );

  /// Returns a shallow copy of this [PatientHistory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientHistory copyWith({
    _ius4lr2t.Patient? patient,
    List<_ij3minqe.ClinicalObservation>? observations,
    List<_i34amkqw.PatientCondition>? conditions,
    List<_ij2xcwyg.MedicalReport>? reports,
    String? dataNotice,
  }) {
    return PatientHistory(
      patient: patient ?? this.patient.copyWith(),
      observations:
          observations ?? this.observations.map((e0) => e0.copyWith()).toList(),
      conditions:
          conditions ?? this.conditions.map((e0) => e0.copyWith()).toList(),
      reports: reports ?? this.reports.map((e0) => e0.copyWith()).toList(),
      dataNotice: dataNotice ?? this.dataNotice,
    );
  }
}
