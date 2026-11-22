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
import 'trend_point.dart' as _iuhrp527;

/// Values of one measurement (same code and unit) over time, with the
/// reference range as printed on the reports (if any).
abstract class TrendSeries
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TrendSeries._({
    required this.code,
    required this.label,
    required this.unit,
    this.refLow,
    this.refHigh,
    required this.points,
  });

  factory TrendSeries({
    required String code,
    required String label,
    required String unit,
    double? refLow,
    double? refHigh,
    required List<_iuhrp527.TrendPoint> points,
  }) = _TrendSeriesImpl;

  factory TrendSeries.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrendSeries(
      code: jsonSerialization['code'] as String,
      label: jsonSerialization['label'] as String,
      unit: jsonSerialization['unit'] as String,
      refLow: (jsonSerialization['refLow'] as num?)?.toDouble(),
      refHigh: (jsonSerialization['refHigh'] as num?)?.toDouble(),
      points: _imw1p0tc.Protocol().deserialize<List<_iuhrp527.TrendPoint>>(
        jsonSerialization['points'],
      ),
    );
  }

  String code;

  String label;

  String unit;

  double? refLow;

  double? refHigh;

  List<_iuhrp527.TrendPoint> points;

  /// Returns a shallow copy of this [TrendSeries]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TrendSeries copyWith({
    String? code,
    String? label,
    String? unit,
    double? refLow,
    double? refHigh,
    List<_iuhrp527.TrendPoint>? points,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrendSeries',
      'code': code,
      'label': label,
      'unit': unit,
      if (refLow != null) 'refLow': refLow,
      if (refHigh != null) 'refHigh': refHigh,
      'points': points.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrendSeries',
      'code': code,
      'label': label,
      'unit': unit,
      if (refLow != null) 'refLow': refLow,
      if (refHigh != null) 'refHigh': refHigh,
      'points': points.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TrendSeriesImpl extends TrendSeries {
  _TrendSeriesImpl({
    required String code,
    required String label,
    required String unit,
    double? refLow,
    double? refHigh,
    required List<_iuhrp527.TrendPoint> points,
  }) : super._(
         code: code,
         label: label,
         unit: unit,
         refLow: refLow,
         refHigh: refHigh,
         points: points,
       );

  /// Returns a shallow copy of this [TrendSeries]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TrendSeries copyWith({
    String? code,
    String? label,
    String? unit,
    Object? refLow = _Undefined,
    Object? refHigh = _Undefined,
    List<_iuhrp527.TrendPoint>? points,
  }) {
    return TrendSeries(
      code: code ?? this.code,
      label: label ?? this.label,
      unit: unit ?? this.unit,
      refLow: refLow is double? ? refLow : this.refLow,
      refHigh: refHigh is double? ? refHigh : this.refHigh,
      points: points ?? this.points.map((e0) => e0.copyWith()).toList(),
    );
  }
}
