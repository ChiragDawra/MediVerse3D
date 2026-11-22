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

/// A user review decision for one draft finding.
abstract class FindingReview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  FindingReview._({
    required this.findingId,
    required this.action,
    this.reportedGrade,
    this.valueNumeric,
    this.unit,
  });

  factory FindingReview({
    required int findingId,
    required String action,
    String? reportedGrade,
    double? valueNumeric,
    String? unit,
  }) = _FindingReviewImpl;

  factory FindingReview.fromJson(Map<String, dynamic> jsonSerialization) {
    return FindingReview(
      findingId: jsonSerialization['findingId'] as int,
      action: jsonSerialization['action'] as String,
      reportedGrade: jsonSerialization['reportedGrade'] as String?,
      valueNumeric: (jsonSerialization['valueNumeric'] as num?)?.toDouble(),
      unit: jsonSerialization['unit'] as String?,
    );
  }

  int findingId;

  /// `confirm` | `unverified` | `reject` | `edit`
  String action;

  /// Optional corrected values (only used with `edit`).
  String? reportedGrade;

  double? valueNumeric;

  String? unit;

  /// Returns a shallow copy of this [FindingReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  FindingReview copyWith({
    int? findingId,
    String? action,
    String? reportedGrade,
    double? valueNumeric,
    String? unit,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'FindingReview',
      'findingId': findingId,
      'action': action,
      if (reportedGrade != null) 'reportedGrade': reportedGrade,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      if (unit != null) 'unit': unit,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'FindingReview',
      'findingId': findingId,
      'action': action,
      if (reportedGrade != null) 'reportedGrade': reportedGrade,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      if (unit != null) 'unit': unit,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _FindingReviewImpl extends FindingReview {
  _FindingReviewImpl({
    required int findingId,
    required String action,
    String? reportedGrade,
    double? valueNumeric,
    String? unit,
  }) : super._(
         findingId: findingId,
         action: action,
         reportedGrade: reportedGrade,
         valueNumeric: valueNumeric,
         unit: unit,
       );

  /// Returns a shallow copy of this [FindingReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  FindingReview copyWith({
    int? findingId,
    String? action,
    Object? reportedGrade = _Undefined,
    Object? valueNumeric = _Undefined,
    Object? unit = _Undefined,
  }) {
    return FindingReview(
      findingId: findingId ?? this.findingId,
      action: action ?? this.action,
      reportedGrade: reportedGrade is String?
          ? reportedGrade
          : this.reportedGrade,
      valueNumeric: valueNumeric is double? ? valueNumeric : this.valueNumeric,
      unit: unit is String? ? unit : this.unit,
    );
  }
}
