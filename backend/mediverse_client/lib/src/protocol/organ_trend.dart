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
import 'descriptor_point.dart' as _i3pf416q;
import 'trend_series.dart' as _ieaeh1j1;

/// Measurements and descriptors over time for one organ (`liver` | `heart` |
/// `body`). No health score: values are shown as reported.
abstract class OrganTrend
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  OrganTrend._({
    required this.organ,
    required this.reportCount,
    this.lastReportDate,
    required this.series,
    required this.descriptors,
  });

  factory OrganTrend({
    required String organ,
    required int reportCount,
    DateTime? lastReportDate,
    required List<_ieaeh1j1.TrendSeries> series,
    required List<_i3pf416q.DescriptorPoint> descriptors,
  }) = _OrganTrendImpl;

  factory OrganTrend.fromJson(Map<String, dynamic> jsonSerialization) {
    return OrganTrend(
      organ: jsonSerialization['organ'] as String,
      reportCount: jsonSerialization['reportCount'] as int,
      lastReportDate: jsonSerialization['lastReportDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastReportDate'],
            ),
      series: _imw1p0tc.Protocol().deserialize<List<_ieaeh1j1.TrendSeries>>(
        jsonSerialization['series'],
      ),
      descriptors: _imw1p0tc.Protocol()
          .deserialize<List<_i3pf416q.DescriptorPoint>>(
            jsonSerialization['descriptors'],
          ),
    );
  }

  String organ;

  int reportCount;

  DateTime? lastReportDate;

  List<_ieaeh1j1.TrendSeries> series;

  List<_i3pf416q.DescriptorPoint> descriptors;

  /// Returns a shallow copy of this [OrganTrend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  OrganTrend copyWith({
    String? organ,
    int? reportCount,
    DateTime? lastReportDate = const _isc.$UndefinedDateTime(),
    List<_ieaeh1j1.TrendSeries>? series,
    List<_i3pf416q.DescriptorPoint>? descriptors,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'OrganTrend',
      'organ': organ,
      'reportCount': reportCount,
      if (lastReportDate != null) 'lastReportDate': lastReportDate?.toJson(),
      'series': series.toJson(valueToJson: (v) => v.toJson()),
      'descriptors': descriptors.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'OrganTrend',
      'organ': organ,
      'reportCount': reportCount,
      if (lastReportDate != null) 'lastReportDate': lastReportDate?.toJson(),
      'series': series.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'descriptors': descriptors.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _OrganTrendImpl extends OrganTrend {
  _OrganTrendImpl({
    required String organ,
    required int reportCount,
    DateTime? lastReportDate,
    required List<_ieaeh1j1.TrendSeries> series,
    required List<_i3pf416q.DescriptorPoint> descriptors,
  }) : super._(
         organ: organ,
         reportCount: reportCount,
         lastReportDate: lastReportDate,
         series: series,
         descriptors: descriptors,
       );

  /// Returns a shallow copy of this [OrganTrend]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  OrganTrend copyWith({
    String? organ,
    int? reportCount,
    DateTime? lastReportDate = const _isc.$UndefinedDateTime(),
    List<_ieaeh1j1.TrendSeries>? series,
    List<_i3pf416q.DescriptorPoint>? descriptors,
  }) {
    return OrganTrend(
      organ: organ ?? this.organ,
      reportCount: reportCount ?? this.reportCount,
      lastReportDate: lastReportDate is _isc.UndefinedSentinel
          ? this.lastReportDate
          : lastReportDate,
      series: series ?? this.series.map((e0) => e0.copyWith()).toList(),
      descriptors:
          descriptors ?? this.descriptors.map((e0) => e0.copyWith()).toList(),
    );
  }
}
