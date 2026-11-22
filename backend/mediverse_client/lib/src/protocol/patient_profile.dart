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

/// Editable personal details and measurements for a patient profile.
/// Never used to alter the 3D anatomy.
abstract class PatientProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientProfile._({
    this.id,
    required this.patientId,
    required this.ownerId,
    this.heightCm,
    this.weightKg,
    this.bloodGroup,
    this.conditions,
    this.allergies,
    required this.updatedAt,
  });

  factory PatientProfile({
    int? id,
    required int patientId,
    required String ownerId,
    double? heightCm,
    double? weightKg,
    String? bloodGroup,
    String? conditions,
    String? allergies,
    required DateTime updatedAt,
  }) = _PatientProfileImpl;

  factory PatientProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientProfile(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      heightCm: (jsonSerialization['heightCm'] as num?)?.toDouble(),
      weightKg: (jsonSerialization['weightKg'] as num?)?.toDouble(),
      bloodGroup: jsonSerialization['bloodGroup'] as String?,
      conditions: jsonSerialization['conditions'] as String?,
      allergies: jsonSerialization['allergies'] as String?,
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  String ownerId;

  double? heightCm;

  double? weightKg;

  String? bloodGroup;

  String? conditions;

  String? allergies;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientProfile copyWith({
    int? id,
    int? patientId,
    String? ownerId,
    double? heightCm,
    double? weightKg,
    String? bloodGroup,
    String? conditions,
    String? allergies,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (conditions != null) 'conditions': conditions,
      if (allergies != null) 'allergies': allergies,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (conditions != null) 'conditions': conditions,
      if (allergies != null) 'allergies': allergies,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientProfileImpl extends PatientProfile {
  _PatientProfileImpl({
    int? id,
    required int patientId,
    required String ownerId,
    double? heightCm,
    double? weightKg,
    String? bloodGroup,
    String? conditions,
    String? allergies,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         ownerId: ownerId,
         heightCm: heightCm,
         weightKg: weightKg,
         bloodGroup: bloodGroup,
         conditions: conditions,
         allergies: allergies,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientProfile copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? ownerId,
    Object? heightCm = _Undefined,
    Object? weightKg = _Undefined,
    Object? bloodGroup = _Undefined,
    Object? conditions = _Undefined,
    Object? allergies = _Undefined,
    DateTime? updatedAt,
  }) {
    return PatientProfile(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      ownerId: ownerId ?? this.ownerId,
      heightCm: heightCm is double? ? heightCm : this.heightCm,
      weightKg: weightKg is double? ? weightKg : this.weightKg,
      bloodGroup: bloodGroup is String? ? bloodGroup : this.bloodGroup,
      conditions: conditions is String? ? conditions : this.conditions,
      allergies: allergies is String? ? allergies : this.allergies,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
