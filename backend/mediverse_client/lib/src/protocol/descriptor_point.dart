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

/// A reported descriptor (e.g. "Grade II fatty infiltration") on a date.
abstract class DescriptorPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DescriptorPoint._({
    required this.date,
    required this.label,
    required this.findingCode,
    required this.reportId,
  });

  factory DescriptorPoint({
    required DateTime date,
    required String label,
    required String findingCode,
    required int reportId,
  }) = _DescriptorPointImpl;

  factory DescriptorPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return DescriptorPoint(
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      label: jsonSerialization['label'] as String,
      findingCode: jsonSerialization['findingCode'] as String,
      reportId: jsonSerialization['reportId'] as int,
    );
  }

  DateTime date;

  String label;

  String findingCode;

  int reportId;

  /// Returns a shallow copy of this [DescriptorPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DescriptorPoint copyWith({
    DateTime? date,
    String? label,
    String? findingCode,
    int? reportId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DescriptorPoint',
      'date': date.toJson(),
      'label': label,
      'findingCode': findingCode,
      'reportId': reportId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DescriptorPoint',
      'date': date.toJson(),
      'label': label,
      'findingCode': findingCode,
      'reportId': reportId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DescriptorPointImpl extends DescriptorPoint {
  _DescriptorPointImpl({
    required DateTime date,
    required String label,
    required String findingCode,
    required int reportId,
  }) : super._(
         date: date,
         label: label,
         findingCode: findingCode,
         reportId: reportId,
       );

  /// Returns a shallow copy of this [DescriptorPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DescriptorPoint copyWith({
    DateTime? date,
    String? label,
    String? findingCode,
    int? reportId,
  }) {
    return DescriptorPoint(
      date: date ?? this.date,
      label: label ?? this.label,
      findingCode: findingCode ?? this.findingCode,
      reportId: reportId ?? this.reportId,
    );
  }
}
