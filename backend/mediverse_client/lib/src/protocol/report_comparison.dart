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
import 'comparison_item.dart' as _im0xv5t3;
import 'report_detail.dart' as _igx8r3v4;

/// Two dated report states plus compatible-only comparison rows.
abstract class ReportComparison
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ReportComparison._({
    required this.older,
    required this.newer,
    required this.items,
    required this.notice,
  });

  factory ReportComparison({
    required _igx8r3v4.ReportDetail older,
    required _igx8r3v4.ReportDetail newer,
    required List<_im0xv5t3.ComparisonItem> items,
    required String notice,
  }) = _ReportComparisonImpl;

  factory ReportComparison.fromJson(Map<String, dynamic> jsonSerialization) {
    return ReportComparison(
      older: _imw1p0tc.Protocol().deserialize<_igx8r3v4.ReportDetail>(
        jsonSerialization['older'],
      ),
      newer: _imw1p0tc.Protocol().deserialize<_igx8r3v4.ReportDetail>(
        jsonSerialization['newer'],
      ),
      items: _imw1p0tc.Protocol().deserialize<List<_im0xv5t3.ComparisonItem>>(
        jsonSerialization['items'],
      ),
      notice: jsonSerialization['notice'] as String,
    );
  }

  _igx8r3v4.ReportDetail older;

  _igx8r3v4.ReportDetail newer;

  List<_im0xv5t3.ComparisonItem> items;

  String notice;

  /// Returns a shallow copy of this [ReportComparison]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ReportComparison copyWith({
    _igx8r3v4.ReportDetail? older,
    _igx8r3v4.ReportDetail? newer,
    List<_im0xv5t3.ComparisonItem>? items,
    String? notice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ReportComparison',
      'older': older.toJson(),
      'newer': newer.toJson(),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
      'notice': notice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ReportComparison',
      'older': older.toJsonForProtocol(),
      'newer': newer.toJsonForProtocol(),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'notice': notice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ReportComparisonImpl extends ReportComparison {
  _ReportComparisonImpl({
    required _igx8r3v4.ReportDetail older,
    required _igx8r3v4.ReportDetail newer,
    required List<_im0xv5t3.ComparisonItem> items,
    required String notice,
  }) : super._(
         older: older,
         newer: newer,
         items: items,
         notice: notice,
       );

  /// Returns a shallow copy of this [ReportComparison]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ReportComparison copyWith({
    _igx8r3v4.ReportDetail? older,
    _igx8r3v4.ReportDetail? newer,
    List<_im0xv5t3.ComparisonItem>? items,
    String? notice,
  }) {
    return ReportComparison(
      older: older ?? this.older.copyWith(),
      newer: newer ?? this.newer.copyWith(),
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
      notice: notice ?? this.notice,
    );
  }
}
