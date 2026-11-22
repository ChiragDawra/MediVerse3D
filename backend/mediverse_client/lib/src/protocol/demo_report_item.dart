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

/// A pre-generated synthetic report that can be added live in the demo.
abstract class DemoReportItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoReportItem._({
    required this.fixtureKey,
    required this.title,
    required this.reportType,
    this.reportDate,
    required this.added,
  });

  factory DemoReportItem({
    required String fixtureKey,
    required String title,
    required String reportType,
    DateTime? reportDate,
    required bool added,
  }) = _DemoReportItemImpl;

  factory DemoReportItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoReportItem(
      fixtureKey: jsonSerialization['fixtureKey'] as String,
      title: jsonSerialization['title'] as String,
      reportType: jsonSerialization['reportType'] as String,
      reportDate: jsonSerialization['reportDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reportDate'],
            ),
      added: _isc.BoolJsonExtension.fromJson(jsonSerialization['added']),
    );
  }

  String fixtureKey;

  String title;

  String reportType;

  DateTime? reportDate;

  bool added;

  /// Returns a shallow copy of this [DemoReportItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoReportItem copyWith({
    String? fixtureKey,
    String? title,
    String? reportType,
    DateTime? reportDate = const _isc.$UndefinedDateTime(),
    bool? added,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoReportItem',
      'fixtureKey': fixtureKey,
      'title': title,
      'reportType': reportType,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'added': added,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoReportItem',
      'fixtureKey': fixtureKey,
      'title': title,
      'reportType': reportType,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'added': added,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoReportItemImpl extends DemoReportItem {
  _DemoReportItemImpl({
    required String fixtureKey,
    required String title,
    required String reportType,
    DateTime? reportDate,
    required bool added,
  }) : super._(
         fixtureKey: fixtureKey,
         title: title,
         reportType: reportType,
         reportDate: reportDate,
         added: added,
       );

  /// Returns a shallow copy of this [DemoReportItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoReportItem copyWith({
    String? fixtureKey,
    String? title,
    String? reportType,
    DateTime? reportDate = const _isc.$UndefinedDateTime(),
    bool? added,
  }) {
    return DemoReportItem(
      fixtureKey: fixtureKey ?? this.fixtureKey,
      title: title ?? this.title,
      reportType: reportType ?? this.reportType,
      reportDate: reportDate is _isc.UndefinedSentinel
          ? this.reportDate
          : reportDate,
      added: added ?? this.added,
    );
  }
}
