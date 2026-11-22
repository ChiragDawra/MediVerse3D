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

/// A source citation inside an explainer answer.
abstract class GuidanceCitation
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  GuidanceCitation._({
    required this.findingKey,
    this.findingId,
    required this.quote,
    this.page,
  });

  factory GuidanceCitation({
    required String findingKey,
    int? findingId,
    required String quote,
    int? page,
  }) = _GuidanceCitationImpl;

  factory GuidanceCitation.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuidanceCitation(
      findingKey: jsonSerialization['findingKey'] as String,
      findingId: jsonSerialization['findingId'] as int?,
      quote: jsonSerialization['quote'] as String,
      page: jsonSerialization['page'] as int?,
    );
  }

  String findingKey;

  int? findingId;

  String quote;

  int? page;

  /// Returns a shallow copy of this [GuidanceCitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  GuidanceCitation copyWith({
    String? findingKey,
    int? findingId,
    String? quote,
    int? page,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuidanceCitation',
      'findingKey': findingKey,
      if (findingId != null) 'findingId': findingId,
      'quote': quote,
      if (page != null) 'page': page,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuidanceCitation',
      'findingKey': findingKey,
      if (findingId != null) 'findingId': findingId,
      'quote': quote,
      if (page != null) 'page': page,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuidanceCitationImpl extends GuidanceCitation {
  _GuidanceCitationImpl({
    required String findingKey,
    int? findingId,
    required String quote,
    int? page,
  }) : super._(
         findingKey: findingKey,
         findingId: findingId,
         quote: quote,
         page: page,
       );

  /// Returns a shallow copy of this [GuidanceCitation]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  GuidanceCitation copyWith({
    String? findingKey,
    Object? findingId = _Undefined,
    String? quote,
    Object? page = _Undefined,
  }) {
    return GuidanceCitation(
      findingKey: findingKey ?? this.findingKey,
      findingId: findingId is int? ? findingId : this.findingId,
      quote: quote ?? this.quote,
      page: page is int? ? page : this.page,
    );
  }
}
