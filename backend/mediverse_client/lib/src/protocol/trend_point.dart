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

/// One reported value on a report date.
abstract class TrendPoint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrendPoint._({
    required this.date,
    required this.value,
    required this.reportId,
  });

  factory TrendPoint({
    required DateTime date,
    required double value,
    required int reportId,
  }) = _TrendPointImpl;

  factory TrendPoint.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrendPoint(
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
      value: (jsonSerialization['value'] as num).toDouble(),
      reportId: jsonSerialization['reportId'] as int,
    );
  }

  DateTime date;

  double value;

  int reportId;

  /// Returns a shallow copy of this [TrendPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrendPoint copyWith({
    DateTime? date,
    double? value,
    int? reportId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrendPoint',
      'date': date.toJson(),
      'value': value,
      'reportId': reportId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrendPoint',
      'date': date.toJson(),
      'value': value,
      'reportId': reportId,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TrendPointImpl extends TrendPoint {
  _TrendPointImpl({
    required DateTime date,
    required double value,
    required int reportId,
  }) : super._(
         date: date,
         value: value,
         reportId: reportId,
       );

  /// Returns a shallow copy of this [TrendPoint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrendPoint copyWith({
    DateTime? date,
    double? value,
    int? reportId,
  }) {
    return TrendPoint(
      date: date ?? this.date,
      value: value ?? this.value,
      reportId: reportId ?? this.reportId,
    );
  }
}
