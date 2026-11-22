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

/// One question/answer turn of the grounded explainer (PRD F4, 13.1).
abstract class GuidanceMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuidanceMessage._({
    this.id,
    required this.ownerId,
    required this.reportId,
    required this.role,
    required this.text,
    required this.findingKeys,
    required this.createdAt,
  });

  factory GuidanceMessage({
    int? id,
    required String ownerId,
    required int reportId,
    required String role,
    required String text,
    required List<String> findingKeys,
    required DateTime createdAt,
  }) = _GuidanceMessageImpl;

  factory GuidanceMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuidanceMessage(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      reportId: jsonSerialization['reportId'] as int,
      role: jsonSerialization['role'] as String,
      text: jsonSerialization['text'] as String,
      findingKeys: _imw1p0tc.Protocol().deserialize<List<String>>(
        jsonSerialization['findingKeys'],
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

  String ownerId;

  int reportId;

  /// `user` | `assistant`
  String role;

  String text;

  /// Finding keys the answer cites (assistant turns).
  List<String> findingKeys;

  DateTime createdAt;

  /// Returns a shallow copy of this [GuidanceMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuidanceMessage copyWith({
    int? id,
    String? ownerId,
    int? reportId,
    String? role,
    String? text,
    List<String>? findingKeys,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuidanceMessage',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'reportId': reportId,
      'role': role,
      'text': text,
      'findingKeys': findingKeys.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuidanceMessage',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'reportId': reportId,
      'role': role,
      'text': text,
      'findingKeys': findingKeys.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuidanceMessageImpl extends GuidanceMessage {
  _GuidanceMessageImpl({
    int? id,
    required String ownerId,
    required int reportId,
    required String role,
    required String text,
    required List<String> findingKeys,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         reportId: reportId,
         role: role,
         text: text,
         findingKeys: findingKeys,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GuidanceMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuidanceMessage copyWith({
    Object? id = _Undefined,
    String? ownerId,
    int? reportId,
    String? role,
    String? text,
    List<String>? findingKeys,
    DateTime? createdAt,
  }) {
    return GuidanceMessage(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      reportId: reportId ?? this.reportId,
      role: role ?? this.role,
      text: text ?? this.text,
      findingKeys: findingKeys ?? this.findingKeys.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
