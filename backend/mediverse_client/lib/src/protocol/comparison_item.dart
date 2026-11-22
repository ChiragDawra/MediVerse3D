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

/// One row of a two-report comparison. Status wording is neutral:
/// increased | decreased | unchanged_as_written | different_reported_descriptions
/// | not_comparable | only_in_older | only_in_newer
abstract class ComparisonItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ComparisonItem._({
    required this.findingCode,
    required this.label,
    this.olderValue,
    this.newerValue,
    this.unit,
    required this.status,
    required this.note,
    this.olderQuote,
    this.newerQuote,
    this.olderMethod,
    this.newerMethod,
  });

  factory ComparisonItem({
    required String findingCode,
    required String label,
    String? olderValue,
    String? newerValue,
    String? unit,
    required String status,
    required String note,
    String? olderQuote,
    String? newerQuote,
    String? olderMethod,
    String? newerMethod,
  }) = _ComparisonItemImpl;

  factory ComparisonItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return ComparisonItem(
      findingCode: jsonSerialization['findingCode'] as String,
      label: jsonSerialization['label'] as String,
      olderValue: jsonSerialization['olderValue'] as String?,
      newerValue: jsonSerialization['newerValue'] as String?,
      unit: jsonSerialization['unit'] as String?,
      status: jsonSerialization['status'] as String,
      note: jsonSerialization['note'] as String,
      olderQuote: jsonSerialization['olderQuote'] as String?,
      newerQuote: jsonSerialization['newerQuote'] as String?,
      olderMethod: jsonSerialization['olderMethod'] as String?,
      newerMethod: jsonSerialization['newerMethod'] as String?,
    );
  }

  String findingCode;

  String label;

  String? olderValue;

  String? newerValue;

  String? unit;

  String status;

  String note;

  String? olderQuote;

  String? newerQuote;

  String? olderMethod;

  String? newerMethod;

  /// Returns a shallow copy of this [ComparisonItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ComparisonItem copyWith({
    String? findingCode,
    String? label,
    String? olderValue,
    String? newerValue,
    String? unit,
    String? status,
    String? note,
    String? olderQuote,
    String? newerQuote,
    String? olderMethod,
    String? newerMethod,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ComparisonItem',
      'findingCode': findingCode,
      'label': label,
      if (olderValue != null) 'olderValue': olderValue,
      if (newerValue != null) 'newerValue': newerValue,
      if (unit != null) 'unit': unit,
      'status': status,
      'note': note,
      if (olderQuote != null) 'olderQuote': olderQuote,
      if (newerQuote != null) 'newerQuote': newerQuote,
      if (olderMethod != null) 'olderMethod': olderMethod,
      if (newerMethod != null) 'newerMethod': newerMethod,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ComparisonItem',
      'findingCode': findingCode,
      'label': label,
      if (olderValue != null) 'olderValue': olderValue,
      if (newerValue != null) 'newerValue': newerValue,
      if (unit != null) 'unit': unit,
      'status': status,
      'note': note,
      if (olderQuote != null) 'olderQuote': olderQuote,
      if (newerQuote != null) 'newerQuote': newerQuote,
      if (olderMethod != null) 'olderMethod': olderMethod,
      if (newerMethod != null) 'newerMethod': newerMethod,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ComparisonItemImpl extends ComparisonItem {
  _ComparisonItemImpl({
    required String findingCode,
    required String label,
    String? olderValue,
    String? newerValue,
    String? unit,
    required String status,
    required String note,
    String? olderQuote,
    String? newerQuote,
    String? olderMethod,
    String? newerMethod,
  }) : super._(
         findingCode: findingCode,
         label: label,
         olderValue: olderValue,
         newerValue: newerValue,
         unit: unit,
         status: status,
         note: note,
         olderQuote: olderQuote,
         newerQuote: newerQuote,
         olderMethod: olderMethod,
         newerMethod: newerMethod,
       );

  /// Returns a shallow copy of this [ComparisonItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ComparisonItem copyWith({
    String? findingCode,
    String? label,
    Object? olderValue = _Undefined,
    Object? newerValue = _Undefined,
    Object? unit = _Undefined,
    String? status,
    String? note,
    Object? olderQuote = _Undefined,
    Object? newerQuote = _Undefined,
    Object? olderMethod = _Undefined,
    Object? newerMethod = _Undefined,
  }) {
    return ComparisonItem(
      findingCode: findingCode ?? this.findingCode,
      label: label ?? this.label,
      olderValue: olderValue is String? ? olderValue : this.olderValue,
      newerValue: newerValue is String? ? newerValue : this.newerValue,
      unit: unit is String? ? unit : this.unit,
      status: status ?? this.status,
      note: note ?? this.note,
      olderQuote: olderQuote is String? ? olderQuote : this.olderQuote,
      newerQuote: newerQuote is String? ? newerQuote : this.newerQuote,
      olderMethod: olderMethod is String? ? olderMethod : this.olderMethod,
      newerMethod: newerMethod is String? ? newerMethod : this.newerMethod,
    );
  }
}
