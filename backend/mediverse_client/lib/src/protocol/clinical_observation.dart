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

/// A dated laboratory or vital-sign observation copied verbatim from Synthea
/// `observations.csv`. These are NOT imaging or pathology reports and must
/// never drive disease-specific 3D overlays on their own.
abstract class ClinicalObservation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClinicalObservation._({
    this.id,
    required this.patientId,
    required this.observedAt,
    this.category,
    required this.codeSystem,
    required this.code,
    required this.description,
    this.valueNumeric,
    required this.valueText,
    this.unit,
    this.encounterId,
    this.encounterClass,
    this.encounterDescription,
    required this.source,
  });

  factory ClinicalObservation({
    int? id,
    required int patientId,
    required DateTime observedAt,
    String? category,
    required String codeSystem,
    required String code,
    required String description,
    double? valueNumeric,
    required String valueText,
    String? unit,
    String? encounterId,
    String? encounterClass,
    String? encounterDescription,
    required String source,
  }) = _ClinicalObservationImpl;

  factory ClinicalObservation.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClinicalObservation(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      observedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['observedAt'],
      ),
      category: jsonSerialization['category'] as String?,
      codeSystem: jsonSerialization['codeSystem'] as String,
      code: jsonSerialization['code'] as String,
      description: jsonSerialization['description'] as String,
      valueNumeric: (jsonSerialization['valueNumeric'] as num?)?.toDouble(),
      valueText: jsonSerialization['valueText'] as String,
      unit: jsonSerialization['unit'] as String?,
      encounterId: jsonSerialization['encounterId'] as String?,
      encounterClass: jsonSerialization['encounterClass'] as String?,
      encounterDescription:
          jsonSerialization['encounterDescription'] as String?,
      source: jsonSerialization['source'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int patientId;

  /// Original observation date-time (Synthea DATE column, UTC).
  DateTime observedAt;

  /// Synthea CATEGORY, e.g. `laboratory`, `vital-signs`.
  String? category;

  String codeSystem;

  String code;

  String description;

  /// Numeric value when Synthea TYPE is `numeric`.
  double? valueNumeric;

  /// Raw VALUE text as found in the CSV.
  String valueText;

  String? unit;

  String? encounterId;

  String? encounterClass;

  String? encounterDescription;

  /// Provenance, e.g. `synthea:observations.csv`.
  String source;

  /// Returns a shallow copy of this [ClinicalObservation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClinicalObservation copyWith({
    int? id,
    int? patientId,
    DateTime? observedAt,
    String? category,
    String? codeSystem,
    String? code,
    String? description,
    double? valueNumeric,
    String? valueText,
    String? unit,
    String? encounterId,
    String? encounterClass,
    String? encounterDescription,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClinicalObservation',
      if (id != null) 'id': id,
      'patientId': patientId,
      'observedAt': observedAt.toJson(),
      if (category != null) 'category': category,
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      'valueText': valueText,
      if (unit != null) 'unit': unit,
      if (encounterId != null) 'encounterId': encounterId,
      if (encounterClass != null) 'encounterClass': encounterClass,
      if (encounterDescription != null)
        'encounterDescription': encounterDescription,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClinicalObservation',
      if (id != null) 'id': id,
      'patientId': patientId,
      'observedAt': observedAt.toJson(),
      if (category != null) 'category': category,
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      'valueText': valueText,
      if (unit != null) 'unit': unit,
      if (encounterId != null) 'encounterId': encounterId,
      if (encounterClass != null) 'encounterClass': encounterClass,
      if (encounterDescription != null)
        'encounterDescription': encounterDescription,
      'source': source,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClinicalObservationImpl extends ClinicalObservation {
  _ClinicalObservationImpl({
    int? id,
    required int patientId,
    required DateTime observedAt,
    String? category,
    required String codeSystem,
    required String code,
    required String description,
    double? valueNumeric,
    required String valueText,
    String? unit,
    String? encounterId,
    String? encounterClass,
    String? encounterDescription,
    required String source,
  }) : super._(
         id: id,
         patientId: patientId,
         observedAt: observedAt,
         category: category,
         codeSystem: codeSystem,
         code: code,
         description: description,
         valueNumeric: valueNumeric,
         valueText: valueText,
         unit: unit,
         encounterId: encounterId,
         encounterClass: encounterClass,
         encounterDescription: encounterDescription,
         source: source,
       );

  /// Returns a shallow copy of this [ClinicalObservation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClinicalObservation copyWith({
    Object? id = _Undefined,
    int? patientId,
    DateTime? observedAt,
    Object? category = _Undefined,
    String? codeSystem,
    String? code,
    String? description,
    Object? valueNumeric = _Undefined,
    String? valueText,
    Object? unit = _Undefined,
    Object? encounterId = _Undefined,
    Object? encounterClass = _Undefined,
    Object? encounterDescription = _Undefined,
    String? source,
  }) {
    return ClinicalObservation(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      observedAt: observedAt ?? this.observedAt,
      category: category is String? ? category : this.category,
      codeSystem: codeSystem ?? this.codeSystem,
      code: code ?? this.code,
      description: description ?? this.description,
      valueNumeric: valueNumeric is double? ? valueNumeric : this.valueNumeric,
      valueText: valueText ?? this.valueText,
      unit: unit is String? ? unit : this.unit,
      encounterId: encounterId is String? ? encounterId : this.encounterId,
      encounterClass: encounterClass is String?
          ? encounterClass
          : this.encounterClass,
      encounterDescription: encounterDescription is String?
          ? encounterDescription
          : this.encounterDescription,
      source: source ?? this.source,
    );
  }
}
