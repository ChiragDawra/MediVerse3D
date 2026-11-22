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

/// One finding drawn on the anatomy.
/// kind: `surface` (dots on a named part) | `anchor` (broad body marker)
/// | `info` (not drawn; shown in panels only, e.g. lab values).
abstract class SceneMarker
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SceneMarker._({
    required this.findingId,
    required this.findingKey,
    required this.findingCode,
    required this.label,
    this.organPart,
    this.anchor,
    required this.kind,
    required this.diagnosticStatus,
    required this.quote,
  });

  factory SceneMarker({
    required int findingId,
    required String findingKey,
    required String findingCode,
    required String label,
    String? organPart,
    String? anchor,
    required String kind,
    required String diagnosticStatus,
    required String quote,
  }) = _SceneMarkerImpl;

  factory SceneMarker.fromJson(Map<String, dynamic> jsonSerialization) {
    return SceneMarker(
      findingId: jsonSerialization['findingId'] as int,
      findingKey: jsonSerialization['findingKey'] as String,
      findingCode: jsonSerialization['findingCode'] as String,
      label: jsonSerialization['label'] as String,
      organPart: jsonSerialization['organPart'] as String?,
      anchor: jsonSerialization['anchor'] as String?,
      kind: jsonSerialization['kind'] as String,
      diagnosticStatus: jsonSerialization['diagnosticStatus'] as String,
      quote: jsonSerialization['quote'] as String,
    );
  }

  int findingId;

  String findingKey;

  String findingCode;

  String label;

  String? organPart;

  String? anchor;

  String kind;

  String diagnosticStatus;

  String quote;

  /// Returns a shallow copy of this [SceneMarker]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SceneMarker copyWith({
    int? findingId,
    String? findingKey,
    String? findingCode,
    String? label,
    String? organPart,
    String? anchor,
    String? kind,
    String? diagnosticStatus,
    String? quote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SceneMarker',
      'findingId': findingId,
      'findingKey': findingKey,
      'findingCode': findingCode,
      'label': label,
      if (organPart != null) 'organPart': organPart,
      if (anchor != null) 'anchor': anchor,
      'kind': kind,
      'diagnosticStatus': diagnosticStatus,
      'quote': quote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SceneMarker',
      'findingId': findingId,
      'findingKey': findingKey,
      'findingCode': findingCode,
      'label': label,
      if (organPart != null) 'organPart': organPart,
      if (anchor != null) 'anchor': anchor,
      'kind': kind,
      'diagnosticStatus': diagnosticStatus,
      'quote': quote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SceneMarkerImpl extends SceneMarker {
  _SceneMarkerImpl({
    required int findingId,
    required String findingKey,
    required String findingCode,
    required String label,
    String? organPart,
    String? anchor,
    required String kind,
    required String diagnosticStatus,
    required String quote,
  }) : super._(
         findingId: findingId,
         findingKey: findingKey,
         findingCode: findingCode,
         label: label,
         organPart: organPart,
         anchor: anchor,
         kind: kind,
         diagnosticStatus: diagnosticStatus,
         quote: quote,
       );

  /// Returns a shallow copy of this [SceneMarker]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SceneMarker copyWith({
    int? findingId,
    String? findingKey,
    String? findingCode,
    String? label,
    Object? organPart = _Undefined,
    Object? anchor = _Undefined,
    String? kind,
    String? diagnosticStatus,
    String? quote,
  }) {
    return SceneMarker(
      findingId: findingId ?? this.findingId,
      findingKey: findingKey ?? this.findingKey,
      findingCode: findingCode ?? this.findingCode,
      label: label ?? this.label,
      organPart: organPart is String? ? organPart : this.organPart,
      anchor: anchor is String? ? anchor : this.anchor,
      kind: kind ?? this.kind,
      diagnosticStatus: diagnosticStatus ?? this.diagnosticStatus,
      quote: quote ?? this.quote,
    );
  }
}
