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

/// A fictional patient. In the demo every patient comes from the Synthea
/// synthetic CSV sample (or a clearly labeled temporary fixture).
abstract class Patient
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Patient._({
    this.id,
    required this.ownerId,
    this.syntheaId,
    required this.displayName,
    this.birthDate,
    this.deathDate,
    this.gender,
    this.city,
    this.state,
    required this.dataSource,
    required this.isSynthetic,
    required this.importedAt,
  });

  factory Patient({
    int? id,
    required String ownerId,
    String? syntheaId,
    required String displayName,
    DateTime? birthDate,
    DateTime? deathDate,
    String? gender,
    String? city,
    String? state,
    required String dataSource,
    required bool isSynthetic,
    required DateTime importedAt,
  }) = _PatientImpl;

  factory Patient.fromJson(Map<String, dynamic> jsonSerialization) {
    return Patient(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      syntheaId: jsonSerialization['syntheaId'] as String?,
      displayName: jsonSerialization['displayName'] as String,
      birthDate: jsonSerialization['birthDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['birthDate']),
      deathDate: jsonSerialization['deathDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['deathDate']),
      gender: jsonSerialization['gender'] as String?,
      city: jsonSerialization['city'] as String?,
      state: jsonSerialization['state'] as String?,
      dataSource: jsonSerialization['dataSource'] as String,
      isSynthetic: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isSynthetic'],
      ),
      importedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['importedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Owner of this record. Every query is scoped to the caller's owner ID.
  String ownerId;

  /// Original Synthea `patients.csv` Id, when imported from Synthea.
  String? syntheaId;

  /// Display name exactly as in Synthea (Synthea appends digits to names).
  String displayName;

  DateTime? birthDate;

  DateTime? deathDate;

  String? gender;

  String? city;

  String? state;

  /// `synthea_csv` or `temporary_fixture`.
  String dataSource;

  /// Always true in this prototype: no real patient data is stored.
  bool isSynthetic;

  DateTime importedAt;

  /// Returns a shallow copy of this [Patient]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Patient copyWith({
    int? id,
    String? ownerId,
    String? syntheaId,
    String? displayName,
    DateTime? birthDate = const _isc.$UndefinedDateTime(),
    DateTime? deathDate = const _isc.$UndefinedDateTime(),
    String? gender,
    String? city,
    String? state,
    String? dataSource,
    bool? isSynthetic,
    DateTime? importedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Patient',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      if (syntheaId != null) 'syntheaId': syntheaId,
      'displayName': displayName,
      if (birthDate != null) 'birthDate': birthDate?.toJson(),
      if (deathDate != null) 'deathDate': deathDate?.toJson(),
      if (gender != null) 'gender': gender,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      'dataSource': dataSource,
      'isSynthetic': isSynthetic,
      'importedAt': importedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Patient',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      if (syntheaId != null) 'syntheaId': syntheaId,
      'displayName': displayName,
      if (birthDate != null) 'birthDate': birthDate?.toJson(),
      if (deathDate != null) 'deathDate': deathDate?.toJson(),
      if (gender != null) 'gender': gender,
      if (city != null) 'city': city,
      if (state != null) 'state': state,
      'dataSource': dataSource,
      'isSynthetic': isSynthetic,
      'importedAt': importedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientImpl extends Patient {
  _PatientImpl({
    int? id,
    required String ownerId,
    String? syntheaId,
    required String displayName,
    DateTime? birthDate,
    DateTime? deathDate,
    String? gender,
    String? city,
    String? state,
    required String dataSource,
    required bool isSynthetic,
    required DateTime importedAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         syntheaId: syntheaId,
         displayName: displayName,
         birthDate: birthDate,
         deathDate: deathDate,
         gender: gender,
         city: city,
         state: state,
         dataSource: dataSource,
         isSynthetic: isSynthetic,
         importedAt: importedAt,
       );

  /// Returns a shallow copy of this [Patient]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Patient copyWith({
    Object? id = _Undefined,
    String? ownerId,
    Object? syntheaId = _Undefined,
    String? displayName,
    DateTime? birthDate = const _isc.$UndefinedDateTime(),
    DateTime? deathDate = const _isc.$UndefinedDateTime(),
    Object? gender = _Undefined,
    Object? city = _Undefined,
    Object? state = _Undefined,
    String? dataSource,
    bool? isSynthetic,
    DateTime? importedAt,
  }) {
    return Patient(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      syntheaId: syntheaId is String? ? syntheaId : this.syntheaId,
      displayName: displayName ?? this.displayName,
      birthDate: birthDate is _isc.UndefinedSentinel
          ? this.birthDate
          : birthDate,
      deathDate: deathDate is _isc.UndefinedSentinel
          ? this.deathDate
          : deathDate,
      gender: gender is String? ? gender : this.gender,
      city: city is String? ? city : this.city,
      state: state is String? ? state : this.state,
      dataSource: dataSource ?? this.dataSource,
      isSynthetic: isSynthetic ?? this.isSynthetic,
      importedAt: importedAt ?? this.importedAt,
    );
  }
}
