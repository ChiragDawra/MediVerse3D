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

/// Persisted scene state for one report, following contracts/scene.v1.json.
abstract class VisualizationState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VisualizationState._({
    this.id,
    required this.reportId,
    required this.patientId,
    required this.sceneId,
    required this.schemaVersion,
    this.organ,
    required this.parametersJson,
    required this.evidenceFindingIds,
    required this.labels,
    required this.warnings,
    required this.illustrative,
    required this.createdAt,
  });

  factory VisualizationState({
    int? id,
    required int reportId,
    required int patientId,
    required String sceneId,
    required String schemaVersion,
    String? organ,
    required String parametersJson,
    required List<String> evidenceFindingIds,
    required List<String> labels,
    required List<String> warnings,
    required bool illustrative,
    required DateTime createdAt,
  }) = _VisualizationStateImpl;

  factory VisualizationState.fromJson(Map<String, dynamic> jsonSerialization) {
    return VisualizationState(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      patientId: jsonSerialization['patientId'] as int,
      sceneId: jsonSerialization['sceneId'] as String,
      schemaVersion: jsonSerialization['schemaVersion'] as String,
      organ: jsonSerialization['organ'] as String?,
      parametersJson: jsonSerialization['parametersJson'] as String,
      evidenceFindingIds: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['evidenceFindingIds'],
      ),
      labels: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['labels'],
      ),
      warnings: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['warnings'],
      ),
      illustrative: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['illustrative'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int reportId;

  int patientId;

  String sceneId;

  String schemaVersion;

  String? organ;

  /// JSON object of string parameters (see scene contract).
  String parametersJson;

  List<String> evidenceFindingIds;

  List<String> labels;

  List<String> warnings;

  bool illustrative;

  DateTime createdAt;

  /// Returns a shallow copy of this [VisualizationState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VisualizationState copyWith({
    int? id,
    int? reportId,
    int? patientId,
    String? sceneId,
    String? schemaVersion,
    String? organ,
    String? parametersJson,
    List<String>? evidenceFindingIds,
    List<String>? labels,
    List<String>? warnings,
    bool? illustrative,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VisualizationState',
      if (id != null) 'id': id,
      'reportId': reportId,
      'patientId': patientId,
      'sceneId': sceneId,
      'schemaVersion': schemaVersion,
      if (organ != null) 'organ': organ,
      'parametersJson': parametersJson,
      'evidenceFindingIds': evidenceFindingIds.toJson(),
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'illustrative': illustrative,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VisualizationState',
      if (id != null) 'id': id,
      'reportId': reportId,
      'patientId': patientId,
      'sceneId': sceneId,
      'schemaVersion': schemaVersion,
      if (organ != null) 'organ': organ,
      'parametersJson': parametersJson,
      'evidenceFindingIds': evidenceFindingIds.toJson(),
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'illustrative': illustrative,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VisualizationStateImpl extends VisualizationState {
  _VisualizationStateImpl({
    int? id,
    required int reportId,
    required int patientId,
    required String sceneId,
    required String schemaVersion,
    String? organ,
    required String parametersJson,
    required List<String> evidenceFindingIds,
    required List<String> labels,
    required List<String> warnings,
    required bool illustrative,
    required DateTime createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         patientId: patientId,
         sceneId: sceneId,
         schemaVersion: schemaVersion,
         organ: organ,
         parametersJson: parametersJson,
         evidenceFindingIds: evidenceFindingIds,
         labels: labels,
         warnings: warnings,
         illustrative: illustrative,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VisualizationState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VisualizationState copyWith({
    Object? id = _Undefined,
    int? reportId,
    int? patientId,
    String? sceneId,
    String? schemaVersion,
    Object? organ = _Undefined,
    String? parametersJson,
    List<String>? evidenceFindingIds,
    List<String>? labels,
    List<String>? warnings,
    bool? illustrative,
    DateTime? createdAt,
  }) {
    return VisualizationState(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      patientId: patientId ?? this.patientId,
      sceneId: sceneId ?? this.sceneId,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      organ: organ is String? ? organ : this.organ,
      parametersJson: parametersJson ?? this.parametersJson,
      evidenceFindingIds:
          evidenceFindingIds ??
          this.evidenceFindingIds.map((e0) => e0).toList(),
      labels: labels ?? this.labels.map((e0) => e0).toList(),
      warnings: warnings ?? this.warnings.map((e0) => e0).toList(),
      illustrative: illustrative ?? this.illustrative,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
