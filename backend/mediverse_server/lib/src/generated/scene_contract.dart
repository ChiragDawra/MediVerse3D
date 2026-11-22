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
import 'package:mediverse_server/src/generated/protocol.dart' as _in4hdkgn;
import 'package:serverpod/serverpod.dart' as _is;

/// Scene contract v1 sent to the 3D viewer. Mirrors contracts/scene.v1.json.
/// Produced only by the server-side deterministic SceneMapper.
abstract class SceneContract
    implements _is.SerializableModel, _is.ProtocolSerialization {
  SceneContract._({
    required this.version,
    required this.patientId,
    required this.reportId,
    this.organ,
    required this.sceneId,
    required this.parameters,
    required this.evidenceFindingIds,
    required this.illustrative,
    required this.labels,
    required this.warnings,
    required this.disclaimer,
    this.reportDate,
    required this.reportDateStatus,
  });

  factory SceneContract({
    required String version,
    required String patientId,
    required String reportId,
    String? organ,
    required String sceneId,
    required Map<String, String> parameters,
    required List<String> evidenceFindingIds,
    required bool illustrative,
    required List<String> labels,
    required List<String> warnings,
    required String disclaimer,
    DateTime? reportDate,
    required String reportDateStatus,
  }) = _SceneContractImpl;

  factory SceneContract.fromJson(Map<String, dynamic> jsonSerialization) {
    return SceneContract(
      version: jsonSerialization['version'] as String,
      patientId: jsonSerialization['patientId'] as String,
      reportId: jsonSerialization['reportId'] as String,
      organ: jsonSerialization['organ'] as String?,
      sceneId: jsonSerialization['sceneId'] as String,
      parameters: _in4hdkgn.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['parameters'],
      ),
      evidenceFindingIds: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['evidenceFindingIds'],
      ),
      illustrative: _is.BoolJsonExtension.fromJson(
        jsonSerialization['illustrative'],
      ),
      labels: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['labels'],
      ),
      warnings: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['warnings'],
      ),
      disclaimer: jsonSerialization['disclaimer'] as String,
      reportDate: jsonSerialization['reportDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reportDate']),
      reportDateStatus: jsonSerialization['reportDateStatus'] as String,
    );
  }

  String version;

  String patientId;

  String reportId;

  String? organ;

  /// One of the allowlisted scene IDs (see SceneIds on the server).
  String sceneId;

  Map<String, String> parameters;

  List<String> evidenceFindingIds;

  bool illustrative;

  List<String> labels;

  List<String> warnings;

  String disclaimer;

  /// Clinical date written on the report (not an observation date).
  DateTime? reportDate;

  String reportDateStatus;

  /// Returns a shallow copy of this [SceneContract]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SceneContract copyWith({
    String? version,
    String? patientId,
    String? reportId,
    String? organ,
    String? sceneId,
    Map<String, String>? parameters,
    List<String>? evidenceFindingIds,
    bool? illustrative,
    List<String>? labels,
    List<String>? warnings,
    String? disclaimer,
    DateTime? reportDate = const _is.$UndefinedDateTime(),
    String? reportDateStatus,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SceneContract',
      'version': version,
      'patientId': patientId,
      'reportId': reportId,
      if (organ != null) 'organ': organ,
      'sceneId': sceneId,
      'parameters': parameters.toJson(),
      'evidenceFindingIds': evidenceFindingIds.toJson(),
      'illustrative': illustrative,
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'disclaimer': disclaimer,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SceneContract',
      'version': version,
      'patientId': patientId,
      'reportId': reportId,
      if (organ != null) 'organ': organ,
      'sceneId': sceneId,
      'parameters': parameters.toJson(),
      'evidenceFindingIds': evidenceFindingIds.toJson(),
      'illustrative': illustrative,
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'disclaimer': disclaimer,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SceneContractImpl extends SceneContract {
  _SceneContractImpl({
    required String version,
    required String patientId,
    required String reportId,
    String? organ,
    required String sceneId,
    required Map<String, String> parameters,
    required List<String> evidenceFindingIds,
    required bool illustrative,
    required List<String> labels,
    required List<String> warnings,
    required String disclaimer,
    DateTime? reportDate,
    required String reportDateStatus,
  }) : super._(
         version: version,
         patientId: patientId,
         reportId: reportId,
         organ: organ,
         sceneId: sceneId,
         parameters: parameters,
         evidenceFindingIds: evidenceFindingIds,
         illustrative: illustrative,
         labels: labels,
         warnings: warnings,
         disclaimer: disclaimer,
         reportDate: reportDate,
         reportDateStatus: reportDateStatus,
       );

  /// Returns a shallow copy of this [SceneContract]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SceneContract copyWith({
    String? version,
    String? patientId,
    String? reportId,
    Object? organ = _Undefined,
    String? sceneId,
    Map<String, String>? parameters,
    List<String>? evidenceFindingIds,
    bool? illustrative,
    List<String>? labels,
    List<String>? warnings,
    String? disclaimer,
    DateTime? reportDate = const _is.$UndefinedDateTime(),
    String? reportDateStatus,
  }) {
    return SceneContract(
      version: version ?? this.version,
      patientId: patientId ?? this.patientId,
      reportId: reportId ?? this.reportId,
      organ: organ is String? ? organ : this.organ,
      sceneId: sceneId ?? this.sceneId,
      parameters:
          parameters ??
          this.parameters.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      evidenceFindingIds:
          evidenceFindingIds ??
          this.evidenceFindingIds.map((e0) => e0).toList(),
      illustrative: illustrative ?? this.illustrative,
      labels: labels ?? this.labels.map((e0) => e0).toList(),
      warnings: warnings ?? this.warnings.map((e0) => e0).toList(),
      disclaimer: disclaimer ?? this.disclaimer,
      reportDate: reportDate is _is.UndefinedSentinel
          ? this.reportDate
          : reportDate,
      reportDateStatus: reportDateStatus ?? this.reportDateStatus,
    );
  }
}
