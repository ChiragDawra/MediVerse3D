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
import 'scene_layer.dart' as _iy12ewra;

/// All reviewed reports of a patient as ordered layers (scene contract v2).
abstract class BodyState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BodyState._({
    required this.patientId,
    required this.layers,
    required this.pendingReviewCount,
    required this.disclaimer,
  });

  factory BodyState({
    required int patientId,
    required List<_iy12ewra.SceneLayer> layers,
    required int pendingReviewCount,
    required String disclaimer,
  }) = _BodyStateImpl;

  factory BodyState.fromJson(Map<String, dynamic> jsonSerialization) {
    return BodyState(
      patientId: jsonSerialization['patientId'] as int,
      layers: _imw1p0tc.Protocol().deserialize<List<_iy12ewra.SceneLayer>>(
        jsonSerialization['layers'],
      ),
      pendingReviewCount: jsonSerialization['pendingReviewCount'] as int,
      disclaimer: jsonSerialization['disclaimer'] as String,
    );
  }

  int patientId;

  List<_iy12ewra.SceneLayer> layers;

  int pendingReviewCount;

  String disclaimer;

  /// Returns a shallow copy of this [BodyState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BodyState copyWith({
    int? patientId,
    List<_iy12ewra.SceneLayer>? layers,
    int? pendingReviewCount,
    String? disclaimer,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BodyState',
      'patientId': patientId,
      'layers': layers.toJson(valueToJson: (v) => v.toJson()),
      'pendingReviewCount': pendingReviewCount,
      'disclaimer': disclaimer,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BodyState',
      'patientId': patientId,
      'layers': layers.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'pendingReviewCount': pendingReviewCount,
      'disclaimer': disclaimer,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BodyStateImpl extends BodyState {
  _BodyStateImpl({
    required int patientId,
    required List<_iy12ewra.SceneLayer> layers,
    required int pendingReviewCount,
    required String disclaimer,
  }) : super._(
         patientId: patientId,
         layers: layers,
         pendingReviewCount: pendingReviewCount,
         disclaimer: disclaimer,
       );

  /// Returns a shallow copy of this [BodyState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BodyState copyWith({
    int? patientId,
    List<_iy12ewra.SceneLayer>? layers,
    int? pendingReviewCount,
    String? disclaimer,
  }) {
    return BodyState(
      patientId: patientId ?? this.patientId,
      layers: layers ?? this.layers.map((e0) => e0.copyWith()).toList(),
      pendingReviewCount: pendingReviewCount ?? this.pendingReviewCount,
      disclaimer: disclaimer ?? this.disclaimer,
    );
  }
}
