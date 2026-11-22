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
import 'scene_marker.dart' as _i5cmiq9d;

/// One reviewed report rendered as a layer. role: `current` (latest) | `past`.
/// ageIndex: 0 for current, 1 for the previous report, and so on.
abstract class SceneLayer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SceneLayer._({
    required this.reportId,
    this.reportDate,
    required this.reportDateStatus,
    required this.reportType,
    required this.title,
    required this.role,
    required this.ageIndex,
    required this.sceneId,
    this.organ,
    required this.parameters,
    required this.labels,
    required this.warnings,
    required this.markers,
  });

  factory SceneLayer({
    required int reportId,
    DateTime? reportDate,
    required String reportDateStatus,
    required String reportType,
    required String title,
    required String role,
    required int ageIndex,
    required String sceneId,
    String? organ,
    required Map<String, String> parameters,
    required List<String> labels,
    required List<String> warnings,
    required List<_i5cmiq9d.SceneMarker> markers,
  }) = _SceneLayerImpl;

  factory SceneLayer.fromJson(Map<String, dynamic> jsonSerialization) {
    return SceneLayer(
      reportId: jsonSerialization['reportId'] as int,
      reportDate: jsonSerialization['reportDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reportDate'],
            ),
      reportDateStatus: jsonSerialization['reportDateStatus'] as String,
      reportType: jsonSerialization['reportType'] as String,
      title: jsonSerialization['title'] as String,
      role: jsonSerialization['role'] as String,
      ageIndex: jsonSerialization['ageIndex'] as int,
      sceneId: jsonSerialization['sceneId'] as String,
      organ: jsonSerialization['organ'] as String?,
      parameters: _imw1p0tc.Protocol().deserialize<Map<String, String>>(
        jsonSerialization['parameters'],
      ),
      labels: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['labels'],
      ),
      warnings: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['warnings'],
      ),
      markers: _imw1p0tc.Protocol().deserialize<List<_i5cmiq9d.SceneMarker>>(
        jsonSerialization['markers'],
      ),
    );
  }

  int reportId;

  DateTime? reportDate;

  String reportDateStatus;

  String reportType;

  String title;

  String role;

  int ageIndex;

  String sceneId;

  String? organ;

  Map<String, String> parameters;

  List<String> labels;

  List<String> warnings;

  List<_i5cmiq9d.SceneMarker> markers;

  /// Returns a shallow copy of this [SceneLayer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SceneLayer copyWith({
    int? reportId,
    DateTime? reportDate = const _isc.$UndefinedDateTime(),
    String? reportDateStatus,
    String? reportType,
    String? title,
    String? role,
    int? ageIndex,
    String? sceneId,
    String? organ,
    Map<String, String>? parameters,
    List<String>? labels,
    List<String>? warnings,
    List<_i5cmiq9d.SceneMarker>? markers,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SceneLayer',
      'reportId': reportId,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
      'reportType': reportType,
      'title': title,
      'role': role,
      'ageIndex': ageIndex,
      'sceneId': sceneId,
      if (organ != null) 'organ': organ,
      'parameters': parameters.toJson(),
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'markers': markers.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SceneLayer',
      'reportId': reportId,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
      'reportType': reportType,
      'title': title,
      'role': role,
      'ageIndex': ageIndex,
      'sceneId': sceneId,
      if (organ != null) 'organ': organ,
      'parameters': parameters.toJson(),
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'markers': markers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SceneLayerImpl extends SceneLayer {
  _SceneLayerImpl({
    required int reportId,
    DateTime? reportDate,
    required String reportDateStatus,
    required String reportType,
    required String title,
    required String role,
    required int ageIndex,
    required String sceneId,
    String? organ,
    required Map<String, String> parameters,
    required List<String> labels,
    required List<String> warnings,
    required List<_i5cmiq9d.SceneMarker> markers,
  }) : super._(
         reportId: reportId,
         reportDate: reportDate,
         reportDateStatus: reportDateStatus,
         reportType: reportType,
         title: title,
         role: role,
         ageIndex: ageIndex,
         sceneId: sceneId,
         organ: organ,
         parameters: parameters,
         labels: labels,
         warnings: warnings,
         markers: markers,
       );

  /// Returns a shallow copy of this [SceneLayer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SceneLayer copyWith({
    int? reportId,
    DateTime? reportDate = const _isc.$UndefinedDateTime(),
    String? reportDateStatus,
    String? reportType,
    String? title,
    String? role,
    int? ageIndex,
    String? sceneId,
    Object? organ = _Undefined,
    Map<String, String>? parameters,
    List<String>? labels,
    List<String>? warnings,
    List<_i5cmiq9d.SceneMarker>? markers,
  }) {
    return SceneLayer(
      reportId: reportId ?? this.reportId,
      reportDate: reportDate is _isc.UndefinedSentinel
          ? this.reportDate
          : reportDate,
      reportDateStatus: reportDateStatus ?? this.reportDateStatus,
      reportType: reportType ?? this.reportType,
      title: title ?? this.title,
      role: role ?? this.role,
      ageIndex: ageIndex ?? this.ageIndex,
      sceneId: sceneId ?? this.sceneId,
      organ: organ is String? ? organ : this.organ,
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
      labels: labels ?? this.labels.map((e0) => e0).toList(),
      warnings: warnings ?? this.warnings.map((e0) => e0).toList(),
      markers: markers ?? this.markers.map((e0) => e0.copyWith()).toList(),
    );
  }
}
