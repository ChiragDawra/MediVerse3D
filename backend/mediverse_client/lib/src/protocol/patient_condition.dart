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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A condition row copied verbatim from Synthea `conditions.csv`.
abstract class PatientCondition
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientCondition._({
    this.id,
    required this.patientId,
    required this.startDate,
    this.stopDate,
    required this.codeSystem,
    required this.code,
    required this.description,
    this.encounterId,
    required this.source,
  });

  factory PatientCondition({
    int? id,
    required int patientId,
    required DateTime startDate,
    DateTime? stopDate,
    required String codeSystem,
    required String code,
    required String description,
    String? encounterId,
    required String source,
  }) = _PatientConditionImpl;

  factory PatientCondition.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientCondition(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      startDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      stopDate: jsonSerialization['stopDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['stopDate']),
      codeSystem: jsonSerialization['codeSystem'] as String,
      code: jsonSerialization['code'] as String,
      description: jsonSerialization['description'] as String,
      encounterId: jsonSerialization['encounterId'] as String?,
      source: jsonSerialization['source'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  DateTime startDate;

  DateTime? stopDate;

  String codeSystem;

  String code;

  String description;

  String? encounterId;

  String source;

  /// Returns a shallow copy of this [PatientCondition]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientCondition copyWith({
    int? id,
    int? patientId,
    DateTime? startDate,
    DateTime? stopDate = const _isc.$UndefinedDateTime(),
    String? codeSystem,
    String? code,
    String? description,
    String? encounterId,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientCondition',
      if (id != null) 'id': id,
      'patientId': patientId,
      'startDate': startDate.toJson(),
      if (stopDate != null) 'stopDate': stopDate?.toJson(),
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (encounterId != null) 'encounterId': encounterId,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientCondition',
      if (id != null) 'id': id,
      'patientId': patientId,
      'startDate': startDate.toJson(),
      if (stopDate != null) 'stopDate': stopDate?.toJson(),
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (encounterId != null) 'encounterId': encounterId,
      'source': source,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientConditionImpl extends PatientCondition {
  _PatientConditionImpl({
    int? id,
    required int patientId,
    required DateTime startDate,
    DateTime? stopDate,
    required String codeSystem,
    required String code,
    required String description,
    String? encounterId,
    required String source,
  }) : super._(
         id: id,
         patientId: patientId,
         startDate: startDate,
         stopDate: stopDate,
         codeSystem: codeSystem,
         code: code,
         description: description,
         encounterId: encounterId,
         source: source,
       );

  /// Returns a shallow copy of this [PatientCondition]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientCondition copyWith({
    Object? id = _Undefined,
    int? patientId,
    DateTime? startDate,
    DateTime? stopDate = const _isc.$UndefinedDateTime(),
    String? codeSystem,
    String? code,
    String? description,
    Object? encounterId = _Undefined,
    String? source,
  }) {
    return PatientCondition(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      startDate: startDate ?? this.startDate,
      stopDate: stopDate is _isc.UndefinedSentinel ? this.stopDate : stopDate,
      codeSystem: codeSystem ?? this.codeSystem,
      code: code ?? this.code,
      description: description ?? this.description,
      encounterId: encounterId is String? ? encounterId : this.encounterId,
      source: source ?? this.source,
    );
  }
}
