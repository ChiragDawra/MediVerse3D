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

/// One evidence-linked finding extracted from a report. Draft findings never
/// activate disease-specific overlays; only `confirmed` or `edited` do.
abstract class MedicalFinding
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MedicalFinding._({
    this.id,
    required this.reportId,
    required this.findingKey,
    required this.category,
    this.organ,
    required this.findingCode,
    required this.diagnosticStatus,
    this.laterality,
    this.siteDescription,
    this.reportedGrade,
    this.reportedStage,
    this.measurementName,
    this.valueNumeric,
    this.valueText,
    this.unit,
    this.referenceRange,
    this.method,
    required this.evidenceQuote,
    this.evidencePage,
    this.organPart,
    required this.quoteVerified,
    required this.reviewStatus,
    this.editedFields,
    this.warnings,
  });

  factory MedicalFinding({
    int? id,
    required int reportId,
    required String findingKey,
    required String category,
    String? organ,
    required String findingCode,
    required String diagnosticStatus,
    String? laterality,
    String? siteDescription,
    String? reportedGrade,
    String? reportedStage,
    String? measurementName,
    double? valueNumeric,
    String? valueText,
    String? unit,
    String? referenceRange,
    String? method,
    required String evidenceQuote,
    int? evidencePage,
    String? organPart,
    required bool quoteVerified,
    required String reviewStatus,
    List<String>? editedFields,
    List<String>? warnings,
  }) = _MedicalFindingImpl;

  factory MedicalFinding.fromJson(Map<String, dynamic> jsonSerialization) {
    return MedicalFinding(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      findingKey: jsonSerialization['findingKey'] as String,
      category: jsonSerialization['category'] as String,
      organ: jsonSerialization['organ'] as String?,
      findingCode: jsonSerialization['findingCode'] as String,
      diagnosticStatus: jsonSerialization['diagnosticStatus'] as String,
      laterality: jsonSerialization['laterality'] as String?,
      siteDescription: jsonSerialization['siteDescription'] as String?,
      reportedGrade: jsonSerialization['reportedGrade'] as String?,
      reportedStage: jsonSerialization['reportedStage'] as String?,
      measurementName: jsonSerialization['measurementName'] as String?,
      valueNumeric: (jsonSerialization['valueNumeric'] as num?)?.toDouble(),
      valueText: jsonSerialization['valueText'] as String?,
      unit: jsonSerialization['unit'] as String?,
      referenceRange: jsonSerialization['referenceRange'] as String?,
      method: jsonSerialization['method'] as String?,
      evidenceQuote: jsonSerialization['evidenceQuote'] as String,
      evidencePage: jsonSerialization['evidencePage'] as int?,
      organPart: jsonSerialization['organPart'] as String?,
      quoteVerified: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['quoteVerified'],
      ),
      reviewStatus: jsonSerialization['reviewStatus'] as String,
      editedFields: jsonSerialization['editedFields'] == null
          ? null
          : _imw1p0tc.Protocol().deserialize<List<String>>(
              jsonSerialization['editedFields'],
            ),
      warnings: jsonSerialization['warnings'] == null
          ? null
          : _imw1p0tc.Protocol().deserialize<List<String>>(
              jsonSerialization['warnings'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int reportId;

  /// Unique within the report, e.g. `f1`.
  String findingKey;

  /// `liver` | `heart` | `cancer` | `unsupported`.
  String category;

  String? organ;

  /// Allowlisted finding code, e.g. `hepatic_steatosis`, `liver_span`,
  /// `alt_level`, `lvef`, `coronary_stenosis`, `unknown`.
  String findingCode;

  /// reported | confirmed | suspected | indeterminate | not_specified
  String diagnosticStatus;

  String? laterality;

  String? siteDescription;

  String? reportedGrade;

  String? reportedStage;

  /// Measurement as written on the report.
  String? measurementName;

  double? valueNumeric;

  String? valueText;

  String? unit;

  String? referenceRange;

  /// Measurement method / modality as stated, e.g. `ultrasound`, `echo`.
  String? method;

  /// Verbatim supporting quote from the source document.
  String evidenceQuote;

  int? evidencePage;

  /// Named organ part / anchor the finding refers to (allowlist in
  /// vocabulary.dart `organParts`), e.g. `liver`, `HRT_LV`, `COR_LAD`.
  String? organPart;

  /// True when the quote was found verbatim in the extracted text.
  bool quoteVerified;

  /// draft | confirmed | edited | unverified | rejected
  String reviewStatus;

  /// Names of fields the user changed during review.
  List<String>? editedFields;

  /// Validator warnings, shown on the review screen.
  List<String>? warnings;

  /// Returns a shallow copy of this [MedicalFinding]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MedicalFinding copyWith({
    int? id,
    int? reportId,
    String? findingKey,
    String? category,
    String? organ,
    String? findingCode,
    String? diagnosticStatus,
    String? laterality,
    String? siteDescription,
    String? reportedGrade,
    String? reportedStage,
    String? measurementName,
    double? valueNumeric,
    String? valueText,
    String? unit,
    String? referenceRange,
    String? method,
    String? evidenceQuote,
    int? evidencePage,
    String? organPart,
    bool? quoteVerified,
    String? reviewStatus,
    List<String>? editedFields = const _isc.$UndefinedList<String>(),
    List<String>? warnings = const _isc.$UndefinedList<String>(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MedicalFinding',
      if (id != null) 'id': id,
      'reportId': reportId,
      'findingKey': findingKey,
      'category': category,
      if (organ != null) 'organ': organ,
      'findingCode': findingCode,
      'diagnosticStatus': diagnosticStatus,
      if (laterality != null) 'laterality': laterality,
      if (siteDescription != null) 'siteDescription': siteDescription,
      if (reportedGrade != null) 'reportedGrade': reportedGrade,
      if (reportedStage != null) 'reportedStage': reportedStage,
      if (measurementName != null) 'measurementName': measurementName,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      if (valueText != null) 'valueText': valueText,
      if (unit != null) 'unit': unit,
      if (referenceRange != null) 'referenceRange': referenceRange,
      if (method != null) 'method': method,
      'evidenceQuote': evidenceQuote,
      if (evidencePage != null) 'evidencePage': evidencePage,
      if (organPart != null) 'organPart': organPart,
      'quoteVerified': quoteVerified,
      'reviewStatus': reviewStatus,
      if (editedFields != null) 'editedFields': editedFields?.toJson(),
      if (warnings != null) 'warnings': warnings?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MedicalFinding',
      if (id != null) 'id': id,
      'reportId': reportId,
      'findingKey': findingKey,
      'category': category,
      if (organ != null) 'organ': organ,
      'findingCode': findingCode,
      'diagnosticStatus': diagnosticStatus,
      if (laterality != null) 'laterality': laterality,
      if (siteDescription != null) 'siteDescription': siteDescription,
      if (reportedGrade != null) 'reportedGrade': reportedGrade,
      if (reportedStage != null) 'reportedStage': reportedStage,
      if (measurementName != null) 'measurementName': measurementName,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      if (valueText != null) 'valueText': valueText,
      if (unit != null) 'unit': unit,
      if (referenceRange != null) 'referenceRange': referenceRange,
      if (method != null) 'method': method,
      'evidenceQuote': evidenceQuote,
      if (evidencePage != null) 'evidencePage': evidencePage,
      if (organPart != null) 'organPart': organPart,
      'quoteVerified': quoteVerified,
      'reviewStatus': reviewStatus,
      if (editedFields != null) 'editedFields': editedFields?.toJson(),
      if (warnings != null) 'warnings': warnings?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MedicalFindingImpl extends MedicalFinding {
  _MedicalFindingImpl({
    int? id,
    required int reportId,
    required String findingKey,
    required String category,
    String? organ,
    required String findingCode,
    required String diagnosticStatus,
    String? laterality,
    String? siteDescription,
    String? reportedGrade,
    String? reportedStage,
    String? measurementName,
    double? valueNumeric,
    String? valueText,
    String? unit,
    String? referenceRange,
    String? method,
    required String evidenceQuote,
    int? evidencePage,
    String? organPart,
    required bool quoteVerified,
    required String reviewStatus,
    List<String>? editedFields,
    List<String>? warnings,
  }) : super._(
         id: id,
         reportId: reportId,
         findingKey: findingKey,
         category: category,
         organ: organ,
         findingCode: findingCode,
         diagnosticStatus: diagnosticStatus,
         laterality: laterality,
         siteDescription: siteDescription,
         reportedGrade: reportedGrade,
         reportedStage: reportedStage,
         measurementName: measurementName,
         valueNumeric: valueNumeric,
         valueText: valueText,
         unit: unit,
         referenceRange: referenceRange,
         method: method,
         evidenceQuote: evidenceQuote,
         evidencePage: evidencePage,
         organPart: organPart,
         quoteVerified: quoteVerified,
         reviewStatus: reviewStatus,
         editedFields: editedFields,
         warnings: warnings,
       );

  /// Returns a shallow copy of this [MedicalFinding]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MedicalFinding copyWith({
    Object? id = _Undefined,
    int? reportId,
    String? findingKey,
    String? category,
    Object? organ = _Undefined,
    String? findingCode,
    String? diagnosticStatus,
    Object? laterality = _Undefined,
    Object? siteDescription = _Undefined,
    Object? reportedGrade = _Undefined,
    Object? reportedStage = _Undefined,
    Object? measurementName = _Undefined,
    Object? valueNumeric = _Undefined,
    Object? valueText = _Undefined,
    Object? unit = _Undefined,
    Object? referenceRange = _Undefined,
    Object? method = _Undefined,
    String? evidenceQuote,
    Object? evidencePage = _Undefined,
    Object? organPart = _Undefined,
    bool? quoteVerified,
    String? reviewStatus,
    List<String>? editedFields = const _isc.$UndefinedList<String>(),
    List<String>? warnings = const _isc.$UndefinedList<String>(),
  }) {
    return MedicalFinding(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      findingKey: findingKey ?? this.findingKey,
      category: category ?? this.category,
      organ: organ is String? ? organ : this.organ,
      findingCode: findingCode ?? this.findingCode,
      diagnosticStatus: diagnosticStatus ?? this.diagnosticStatus,
      laterality: laterality is String? ? laterality : this.laterality,
      siteDescription: siteDescription is String?
          ? siteDescription
          : this.siteDescription,
      reportedGrade: reportedGrade is String?
          ? reportedGrade
          : this.reportedGrade,
      reportedStage: reportedStage is String?
          ? reportedStage
          : this.reportedStage,
      measurementName: measurementName is String?
          ? measurementName
          : this.measurementName,
      valueNumeric: valueNumeric is double? ? valueNumeric : this.valueNumeric,
      valueText: valueText is String? ? valueText : this.valueText,
      unit: unit is String? ? unit : this.unit,
      referenceRange: referenceRange is String?
          ? referenceRange
          : this.referenceRange,
      method: method is String? ? method : this.method,
      evidenceQuote: evidenceQuote ?? this.evidenceQuote,
      evidencePage: evidencePage is int? ? evidencePage : this.evidencePage,
      organPart: organPart is String? ? organPart : this.organPart,
      quoteVerified: quoteVerified ?? this.quoteVerified,
      reviewStatus: reviewStatus ?? this.reviewStatus,
      editedFields: editedFields is _isc.UndefinedSentinel
          ? this.editedFields?.map((e0) => e0).toList()
          : editedFields,
      warnings: warnings is _isc.UndefinedSentinel
          ? this.warnings?.map((e0) => e0).toList()
          : warnings,
    );
  }
}
