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
import 'dart:async' as _ida;
import 'package:mediverse_server/src/generated/protocol.dart' as _in4hdkgn;
import 'package:serverpod/serverpod.dart' as _is;

/// One evidence-linked finding extracted from a report. Draft findings never
/// activate disease-specific overlays; only `confirmed` or `edited` do.
abstract class MedicalFinding
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
      quoteVerified: _is.BoolJsonExtension.fromJson(
        jsonSerialization['quoteVerified'],
      ),
      reviewStatus: jsonSerialization['reviewStatus'] as String,
      editedFields: jsonSerialization['editedFields'] == null
          ? null
          : _in4hdkgn.Protocol().deserialize<List<String>>(
              jsonSerialization['editedFields'],
            ),
      warnings: jsonSerialization['warnings'] == null
          ? null
          : _in4hdkgn.Protocol().deserialize<List<String>>(
              jsonSerialization['warnings'],
            ),
    );
  }

  static final t = MedicalFindingTable();

  static const db = MedicalFindingRepository._();

  @override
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

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MedicalFinding]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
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
    List<String>? editedFields = const _is.$UndefinedList<String>(),
    List<String>? warnings = const _is.$UndefinedList<String>(),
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

  static MedicalFindingInclude include() {
    return MedicalFindingInclude._();
  }

  static MedicalFindingIncludeList includeList({
    _is.WhereExpressionBuilder<MedicalFindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    MedicalFindingInclude? include,
  }) {
    return MedicalFindingIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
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
  @_is.useResult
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
    List<String>? editedFields = const _is.$UndefinedList<String>(),
    List<String>? warnings = const _is.$UndefinedList<String>(),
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
      editedFields: editedFields is _is.UndefinedSentinel
          ? this.editedFields?.map((e0) => e0).toList()
          : editedFields,
      warnings: warnings is _is.UndefinedSentinel
          ? this.warnings?.map((e0) => e0).toList()
          : warnings,
    );
  }
}

class MedicalFindingUpdateTable extends _is.UpdateTable<MedicalFindingTable> {
  MedicalFindingUpdateTable(super.table);

  _is.ColumnValue<int, int> reportId(int value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<String, String> findingKey(String value) => _is.ColumnValue(
    table.findingKey,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> organ(String? value) => _is.ColumnValue(
    table.organ,
    value,
  );

  _is.ColumnValue<String, String> findingCode(String value) => _is.ColumnValue(
    table.findingCode,
    value,
  );

  _is.ColumnValue<String, String> diagnosticStatus(String value) =>
      _is.ColumnValue(
        table.diagnosticStatus,
        value,
      );

  _is.ColumnValue<String, String> laterality(String? value) => _is.ColumnValue(
    table.laterality,
    value,
  );

  _is.ColumnValue<String, String> siteDescription(String? value) =>
      _is.ColumnValue(
        table.siteDescription,
        value,
      );

  _is.ColumnValue<String, String> reportedGrade(String? value) =>
      _is.ColumnValue(
        table.reportedGrade,
        value,
      );

  _is.ColumnValue<String, String> reportedStage(String? value) =>
      _is.ColumnValue(
        table.reportedStage,
        value,
      );

  _is.ColumnValue<String, String> measurementName(String? value) =>
      _is.ColumnValue(
        table.measurementName,
        value,
      );

  _is.ColumnValue<double, double> valueNumeric(double? value) =>
      _is.ColumnValue(
        table.valueNumeric,
        value,
      );

  _is.ColumnValue<String, String> valueText(String? value) => _is.ColumnValue(
    table.valueText,
    value,
  );

  _is.ColumnValue<String, String> unit(String? value) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<String, String> referenceRange(String? value) =>
      _is.ColumnValue(
        table.referenceRange,
        value,
      );

  _is.ColumnValue<String, String> method(String? value) => _is.ColumnValue(
    table.method,
    value,
  );

  _is.ColumnValue<String, String> evidenceQuote(String value) =>
      _is.ColumnValue(
        table.evidenceQuote,
        value,
      );

  _is.ColumnValue<int, int> evidencePage(int? value) => _is.ColumnValue(
    table.evidencePage,
    value,
  );

  _is.ColumnValue<String, String> organPart(String? value) => _is.ColumnValue(
    table.organPart,
    value,
  );

  _is.ColumnValue<bool, bool> quoteVerified(bool value) => _is.ColumnValue(
    table.quoteVerified,
    value,
  );

  _is.ColumnValue<String, String> reviewStatus(String value) => _is.ColumnValue(
    table.reviewStatus,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> editedFields(
    List<String>? value,
  ) => _is.ColumnValue(
    table.editedFields,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> warnings(List<String>? value) =>
      _is.ColumnValue(
        table.warnings,
        value,
      );
}

class MedicalFindingTable extends _is.Table<int?> {
  MedicalFindingTable({super.tableRelation})
    : super(tableName: 'medical_finding') {
    updateTable = MedicalFindingUpdateTable(this);
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    findingKey = _is.ColumnString(
      'findingKey',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    organ = _is.ColumnString(
      'organ',
      this,
    );
    findingCode = _is.ColumnString(
      'findingCode',
      this,
    );
    diagnosticStatus = _is.ColumnString(
      'diagnosticStatus',
      this,
    );
    laterality = _is.ColumnString(
      'laterality',
      this,
    );
    siteDescription = _is.ColumnString(
      'siteDescription',
      this,
    );
    reportedGrade = _is.ColumnString(
      'reportedGrade',
      this,
    );
    reportedStage = _is.ColumnString(
      'reportedStage',
      this,
    );
    measurementName = _is.ColumnString(
      'measurementName',
      this,
    );
    valueNumeric = _is.ColumnDouble(
      'valueNumeric',
      this,
    );
    valueText = _is.ColumnString(
      'valueText',
      this,
    );
    unit = _is.ColumnString(
      'unit',
      this,
    );
    referenceRange = _is.ColumnString(
      'referenceRange',
      this,
    );
    method = _is.ColumnString(
      'method',
      this,
    );
    evidenceQuote = _is.ColumnString(
      'evidenceQuote',
      this,
    );
    evidencePage = _is.ColumnInt(
      'evidencePage',
      this,
    );
    organPart = _is.ColumnString(
      'organPart',
      this,
    );
    quoteVerified = _is.ColumnBool(
      'quoteVerified',
      this,
    );
    reviewStatus = _is.ColumnString(
      'reviewStatus',
      this,
    );
    editedFields = _is.ColumnSerializable<List<String>>(
      'editedFields',
      this,
    );
    warnings = _is.ColumnSerializable<List<String>>(
      'warnings',
      this,
    );
  }

  late final MedicalFindingUpdateTable updateTable;

  late final _is.ColumnInt reportId;

  /// Unique within the report, e.g. `f1`.
  late final _is.ColumnString findingKey;

  /// `liver` | `heart` | `cancer` | `unsupported`.
  late final _is.ColumnString category;

  late final _is.ColumnString organ;

  /// Allowlisted finding code, e.g. `hepatic_steatosis`, `liver_span`,
  /// `alt_level`, `lvef`, `coronary_stenosis`, `unknown`.
  late final _is.ColumnString findingCode;

  /// reported | confirmed | suspected | indeterminate | not_specified
  late final _is.ColumnString diagnosticStatus;

  late final _is.ColumnString laterality;

  late final _is.ColumnString siteDescription;

  late final _is.ColumnString reportedGrade;

  late final _is.ColumnString reportedStage;

  /// Measurement as written on the report.
  late final _is.ColumnString measurementName;

  late final _is.ColumnDouble valueNumeric;

  late final _is.ColumnString valueText;

  late final _is.ColumnString unit;

  late final _is.ColumnString referenceRange;

  /// Measurement method / modality as stated, e.g. `ultrasound`, `echo`.
  late final _is.ColumnString method;

  /// Verbatim supporting quote from the source document.
  late final _is.ColumnString evidenceQuote;

  late final _is.ColumnInt evidencePage;

  /// Named organ part / anchor the finding refers to (allowlist in
  /// vocabulary.dart `organParts`), e.g. `liver`, `HRT_LV`, `COR_LAD`.
  late final _is.ColumnString organPart;

  /// True when the quote was found verbatim in the extracted text.
  late final _is.ColumnBool quoteVerified;

  /// draft | confirmed | edited | unverified | rejected
  late final _is.ColumnString reviewStatus;

  /// Names of fields the user changed during review.
  late final _is.ColumnSerializable<List<String>> editedFields;

  /// Validator warnings, shown on the review screen.
  late final _is.ColumnSerializable<List<String>> warnings;

  @override
  List<_is.Column> get columns => [
    id,
    reportId,
    findingKey,
    category,
    organ,
    findingCode,
    diagnosticStatus,
    laterality,
    siteDescription,
    reportedGrade,
    reportedStage,
    measurementName,
    valueNumeric,
    valueText,
    unit,
    referenceRange,
    method,
    evidenceQuote,
    evidencePage,
    organPart,
    quoteVerified,
    reviewStatus,
    editedFields,
    warnings,
  ];
}

class MedicalFindingInclude extends _is.IncludeObject {
  MedicalFindingInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MedicalFinding.t;
}

class MedicalFindingIncludeList extends _is.IncludeList {
  MedicalFindingIncludeList._({
    _is.WhereExpressionBuilder<MedicalFindingTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MedicalFinding.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MedicalFinding.t;
}

class MedicalFindingRepository {
  const MedicalFindingRepository._();

  /// Returns a list of [MedicalFinding]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<MedicalFinding>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalFindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MedicalFinding>(
      where: where?.call(MedicalFinding.t),
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MedicalFinding]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `MedicalFinding.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<MedicalFinding>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalFindingTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MedicalFinding>(
      where: where?.call(MedicalFinding.t),
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MedicalFinding] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<MedicalFinding?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalFindingTable>? where,
    int? offset,
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MedicalFinding>(
      where: where?.call(MedicalFinding.t),
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MedicalFinding] by its [id] or null if no such row exists.
  Future<MedicalFinding?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MedicalFinding>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MedicalFinding]s in the list and returns the inserted rows.
  ///
  /// The returned [MedicalFinding]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalFinding>> insert(
    _is.DatabaseSession session,
    List<MedicalFinding> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MedicalFinding>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MedicalFinding] and returns the inserted row.
  ///
  /// The returned [MedicalFinding] will have its `id` field set.
  Future<MedicalFinding> insertRow(
    _is.DatabaseSession session,
    MedicalFinding row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MedicalFinding>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MedicalFinding]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [MedicalFinding]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalFinding>> upsert(
    _is.DatabaseSession session,
    List<MedicalFinding> rows, {
    required _is.ColumnSelections<MedicalFindingTable> conflictColumns,
    _is.ColumnSelections<MedicalFindingTable>? updateColumns,
    _is.WhereExpressionBuilder<MedicalFindingTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MedicalFinding>(
      rows,
      conflictColumns: conflictColumns(MedicalFinding.t),
      updateColumns: updateColumns?.call(MedicalFinding.t),
      updateWhere: updateWhere?.call(MedicalFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MedicalFinding] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [MedicalFinding] will have its `id` field set.
  Future<MedicalFinding?> upsertRow(
    _is.DatabaseSession session,
    MedicalFinding row, {
    required _is.ColumnSelections<MedicalFindingTable> conflictColumns,
    _is.ColumnSelections<MedicalFindingTable>? updateColumns,
    _is.WhereExpressionBuilder<MedicalFindingTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MedicalFinding>(
      row,
      conflictColumns: conflictColumns(MedicalFinding.t),
      updateColumns: updateColumns?.call(MedicalFinding.t),
      updateWhere: updateWhere?.call(MedicalFinding.t),
      transaction: transaction,
    );
  }

  /// Updates all [MedicalFinding]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalFinding>> update(
    _is.DatabaseSession session,
    List<MedicalFinding> rows, {
    _is.ColumnSelections<MedicalFindingTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MedicalFinding>(
      rows,
      columns: columns?.call(MedicalFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MedicalFinding]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MedicalFinding> updateRow(
    _is.DatabaseSession session,
    MedicalFinding row, {
    _is.ColumnSelections<MedicalFindingTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MedicalFinding>(
      row,
      columns: columns?.call(MedicalFinding.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MedicalFinding] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MedicalFinding?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MedicalFindingUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MedicalFinding>(
      id,
      columnValues: columnValues(MedicalFinding.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MedicalFinding]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalFinding>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MedicalFindingUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MedicalFindingTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MedicalFinding>(
      columnValues: columnValues(MedicalFinding.t.updateTable),
      where: where(MedicalFinding.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MedicalFinding]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalFinding>> delete(
    _is.DatabaseSession session,
    List<MedicalFinding> rows, {
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MedicalFinding>(
      rows,
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MedicalFinding].
  Future<MedicalFinding> deleteRow(
    _is.DatabaseSession session,
    MedicalFinding row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MedicalFinding>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalFinding>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MedicalFindingTable> where,
    _is.OrderByBuilder<MedicalFindingTable>? orderBy,
    _is.OrderByListBuilder<MedicalFindingTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MedicalFinding>(
      where: where(MedicalFinding.t),
      orderBy: orderBy?.call(MedicalFinding.t),
      orderByList: orderByList?.call(MedicalFinding.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalFindingTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MedicalFinding>(
      where: where?.call(MedicalFinding.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MedicalFinding] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MedicalFindingTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MedicalFinding>(
      where: where(MedicalFinding.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
