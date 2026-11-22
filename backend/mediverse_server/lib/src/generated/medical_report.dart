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
import 'package:serverpod/serverpod.dart' as _is;

/// A medical report document (synthetic fixture or user upload).
/// `reportDate` is the clinical date written on the report and is kept
/// separate from `uploadedAt` and from Synthea observation dates.
abstract class MedicalReport
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MedicalReport._({
    this.id,
    required this.patientId,
    required this.ownerId,
    this.fixtureKey,
    required this.title,
    required this.reportType,
    this.reportDate,
    required this.reportDateStatus,
    required this.uploadedAt,
    this.storagePath,
    this.mimeType,
    this.fileSizeBytes,
    this.sha256,
    required this.processingStatus,
    required this.source,
    this.extractionAdapter,
    this.extractionVersion,
    this.sourceText,
    required this.isSynthetic,
    this.consentVersion,
  });

  factory MedicalReport({
    int? id,
    required int patientId,
    required String ownerId,
    String? fixtureKey,
    required String title,
    required String reportType,
    DateTime? reportDate,
    required String reportDateStatus,
    required DateTime uploadedAt,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256,
    required String processingStatus,
    required String source,
    String? extractionAdapter,
    String? extractionVersion,
    String? sourceText,
    required bool isSynthetic,
    String? consentVersion,
  }) = _MedicalReportImpl;

  factory MedicalReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return MedicalReport(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      fixtureKey: jsonSerialization['fixtureKey'] as String?,
      title: jsonSerialization['title'] as String,
      reportType: jsonSerialization['reportType'] as String,
      reportDate: jsonSerialization['reportDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reportDate']),
      reportDateStatus: jsonSerialization['reportDateStatus'] as String,
      uploadedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['uploadedAt'],
      ),
      storagePath: jsonSerialization['storagePath'] as String?,
      mimeType: jsonSerialization['mimeType'] as String?,
      fileSizeBytes: jsonSerialization['fileSizeBytes'] as int?,
      sha256: jsonSerialization['sha256'] as String?,
      processingStatus: jsonSerialization['processingStatus'] as String,
      source: jsonSerialization['source'] as String,
      extractionAdapter: jsonSerialization['extractionAdapter'] as String?,
      extractionVersion: jsonSerialization['extractionVersion'] as String?,
      sourceText: jsonSerialization['sourceText'] as String?,
      isSynthetic: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isSynthetic'],
      ),
      consentVersion: jsonSerialization['consentVersion'] as String?,
    );
  }

  static final t = MedicalReportTable();

  static const db = MedicalReportRepository._();

  @override
  int? id;

  int patientId;

  String ownerId;

  /// Stable key for synthetic fixtures (idempotent seeding), else null.
  String? fixtureKey;

  String title;

  /// e.g. `ultrasound`, `echocardiogram`, `lab_panel`, `unknown`.
  String reportType;

  /// Date written on the report; null when not stated.
  DateTime? reportDate;

  /// `reported` | `missing` (then UI sorts by upload date, labeled as such).
  String reportDateStatus;

  DateTime uploadedAt;

  /// Private storage key (never a public URL).
  String? storagePath;

  String? mimeType;

  int? fileSizeBytes;

  String? sha256;

  /// selected | uploading | uploaded | analyzing | needs_review | confirmed
  /// | scene_ready | unsupported_text_only | failed
  String processingStatus;

  /// `synthetic_fixture` | `upload`.
  String source;

  /// Extraction adapter that produced the draft, e.g. `mock-v1`, `gemini`.
  String? extractionAdapter;

  String? extractionVersion;

  /// Plain-text body when available (fixtures / extracted text).
  String? sourceText;

  bool isSynthetic;

  /// Version of the AI-processing notice the user accepted before upload
  /// (`synthetic-fixture` for bundled demo reports).
  String? consentVersion;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MedicalReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MedicalReport copyWith({
    int? id,
    int? patientId,
    String? ownerId,
    String? fixtureKey,
    String? title,
    String? reportType,
    DateTime? reportDate = const _is.$UndefinedDateTime(),
    String? reportDateStatus,
    DateTime? uploadedAt,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256,
    String? processingStatus,
    String? source,
    String? extractionAdapter,
    String? extractionVersion,
    String? sourceText,
    bool? isSynthetic,
    String? consentVersion,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MedicalReport',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (fixtureKey != null) 'fixtureKey': fixtureKey,
      'title': title,
      'reportType': reportType,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
      'uploadedAt': uploadedAt.toJson(),
      if (storagePath != null) 'storagePath': storagePath,
      if (mimeType != null) 'mimeType': mimeType,
      if (fileSizeBytes != null) 'fileSizeBytes': fileSizeBytes,
      if (sha256 != null) 'sha256': sha256,
      'processingStatus': processingStatus,
      'source': source,
      if (extractionAdapter != null) 'extractionAdapter': extractionAdapter,
      if (extractionVersion != null) 'extractionVersion': extractionVersion,
      if (sourceText != null) 'sourceText': sourceText,
      'isSynthetic': isSynthetic,
      if (consentVersion != null) 'consentVersion': consentVersion,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MedicalReport',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (fixtureKey != null) 'fixtureKey': fixtureKey,
      'title': title,
      'reportType': reportType,
      if (reportDate != null) 'reportDate': reportDate?.toJson(),
      'reportDateStatus': reportDateStatus,
      'uploadedAt': uploadedAt.toJson(),
      if (storagePath != null) 'storagePath': storagePath,
      if (mimeType != null) 'mimeType': mimeType,
      if (fileSizeBytes != null) 'fileSizeBytes': fileSizeBytes,
      if (sha256 != null) 'sha256': sha256,
      'processingStatus': processingStatus,
      'source': source,
      if (extractionAdapter != null) 'extractionAdapter': extractionAdapter,
      if (extractionVersion != null) 'extractionVersion': extractionVersion,
      if (sourceText != null) 'sourceText': sourceText,
      'isSynthetic': isSynthetic,
      if (consentVersion != null) 'consentVersion': consentVersion,
    };
  }

  static MedicalReportInclude include() {
    return MedicalReportInclude._();
  }

  static MedicalReportIncludeList includeList({
    _is.WhereExpressionBuilder<MedicalReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    MedicalReportInclude? include,
  }) {
    return MedicalReportIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MedicalReportImpl extends MedicalReport {
  _MedicalReportImpl({
    int? id,
    required int patientId,
    required String ownerId,
    String? fixtureKey,
    required String title,
    required String reportType,
    DateTime? reportDate,
    required String reportDateStatus,
    required DateTime uploadedAt,
    String? storagePath,
    String? mimeType,
    int? fileSizeBytes,
    String? sha256,
    required String processingStatus,
    required String source,
    String? extractionAdapter,
    String? extractionVersion,
    String? sourceText,
    required bool isSynthetic,
    String? consentVersion,
  }) : super._(
         id: id,
         patientId: patientId,
         ownerId: ownerId,
         fixtureKey: fixtureKey,
         title: title,
         reportType: reportType,
         reportDate: reportDate,
         reportDateStatus: reportDateStatus,
         uploadedAt: uploadedAt,
         storagePath: storagePath,
         mimeType: mimeType,
         fileSizeBytes: fileSizeBytes,
         sha256: sha256,
         processingStatus: processingStatus,
         source: source,
         extractionAdapter: extractionAdapter,
         extractionVersion: extractionVersion,
         sourceText: sourceText,
         isSynthetic: isSynthetic,
         consentVersion: consentVersion,
       );

  /// Returns a shallow copy of this [MedicalReport]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MedicalReport copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? ownerId,
    Object? fixtureKey = _Undefined,
    String? title,
    String? reportType,
    DateTime? reportDate = const _is.$UndefinedDateTime(),
    String? reportDateStatus,
    DateTime? uploadedAt,
    Object? storagePath = _Undefined,
    Object? mimeType = _Undefined,
    Object? fileSizeBytes = _Undefined,
    Object? sha256 = _Undefined,
    String? processingStatus,
    String? source,
    Object? extractionAdapter = _Undefined,
    Object? extractionVersion = _Undefined,
    Object? sourceText = _Undefined,
    bool? isSynthetic,
    Object? consentVersion = _Undefined,
  }) {
    return MedicalReport(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      ownerId: ownerId ?? this.ownerId,
      fixtureKey: fixtureKey is String? ? fixtureKey : this.fixtureKey,
      title: title ?? this.title,
      reportType: reportType ?? this.reportType,
      reportDate: reportDate is _is.UndefinedSentinel
          ? this.reportDate
          : reportDate,
      reportDateStatus: reportDateStatus ?? this.reportDateStatus,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      storagePath: storagePath is String? ? storagePath : this.storagePath,
      mimeType: mimeType is String? ? mimeType : this.mimeType,
      fileSizeBytes: fileSizeBytes is int? ? fileSizeBytes : this.fileSizeBytes,
      sha256: sha256 is String? ? sha256 : this.sha256,
      processingStatus: processingStatus ?? this.processingStatus,
      source: source ?? this.source,
      extractionAdapter: extractionAdapter is String?
          ? extractionAdapter
          : this.extractionAdapter,
      extractionVersion: extractionVersion is String?
          ? extractionVersion
          : this.extractionVersion,
      sourceText: sourceText is String? ? sourceText : this.sourceText,
      isSynthetic: isSynthetic ?? this.isSynthetic,
      consentVersion: consentVersion is String?
          ? consentVersion
          : this.consentVersion,
    );
  }
}

class MedicalReportUpdateTable extends _is.UpdateTable<MedicalReportTable> {
  MedicalReportUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> ownerId(String value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<String, String> fixtureKey(String? value) => _is.ColumnValue(
    table.fixtureKey,
    value,
  );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> reportType(String value) => _is.ColumnValue(
    table.reportType,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> reportDate(DateTime? value) =>
      _is.ColumnValue(
        table.reportDate,
        value,
      );

  _is.ColumnValue<String, String> reportDateStatus(String value) =>
      _is.ColumnValue(
        table.reportDateStatus,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> uploadedAt(DateTime value) =>
      _is.ColumnValue(
        table.uploadedAt,
        value,
      );

  _is.ColumnValue<String, String> storagePath(String? value) => _is.ColumnValue(
    table.storagePath,
    value,
  );

  _is.ColumnValue<String, String> mimeType(String? value) => _is.ColumnValue(
    table.mimeType,
    value,
  );

  _is.ColumnValue<int, int> fileSizeBytes(int? value) => _is.ColumnValue(
    table.fileSizeBytes,
    value,
  );

  _is.ColumnValue<String, String> sha256(String? value) => _is.ColumnValue(
    table.sha256,
    value,
  );

  _is.ColumnValue<String, String> processingStatus(String value) =>
      _is.ColumnValue(
        table.processingStatus,
        value,
      );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );

  _is.ColumnValue<String, String> extractionAdapter(String? value) =>
      _is.ColumnValue(
        table.extractionAdapter,
        value,
      );

  _is.ColumnValue<String, String> extractionVersion(String? value) =>
      _is.ColumnValue(
        table.extractionVersion,
        value,
      );

  _is.ColumnValue<String, String> sourceText(String? value) => _is.ColumnValue(
    table.sourceText,
    value,
  );

  _is.ColumnValue<bool, bool> isSynthetic(bool value) => _is.ColumnValue(
    table.isSynthetic,
    value,
  );

  _is.ColumnValue<String, String> consentVersion(String? value) =>
      _is.ColumnValue(
        table.consentVersion,
        value,
      );
}

class MedicalReportTable extends _is.Table<int?> {
  MedicalReportTable({super.tableRelation})
    : super(tableName: 'medical_report') {
    updateTable = MedicalReportUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    ownerId = _is.ColumnString(
      'ownerId',
      this,
    );
    fixtureKey = _is.ColumnString(
      'fixtureKey',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    reportType = _is.ColumnString(
      'reportType',
      this,
    );
    reportDate = _is.ColumnDateTime(
      'reportDate',
      this,
    );
    reportDateStatus = _is.ColumnString(
      'reportDateStatus',
      this,
    );
    uploadedAt = _is.ColumnDateTime(
      'uploadedAt',
      this,
    );
    storagePath = _is.ColumnString(
      'storagePath',
      this,
    );
    mimeType = _is.ColumnString(
      'mimeType',
      this,
    );
    fileSizeBytes = _is.ColumnInt(
      'fileSizeBytes',
      this,
    );
    sha256 = _is.ColumnString(
      'sha256',
      this,
    );
    processingStatus = _is.ColumnString(
      'processingStatus',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
    extractionAdapter = _is.ColumnString(
      'extractionAdapter',
      this,
    );
    extractionVersion = _is.ColumnString(
      'extractionVersion',
      this,
    );
    sourceText = _is.ColumnString(
      'sourceText',
      this,
    );
    isSynthetic = _is.ColumnBool(
      'isSynthetic',
      this,
    );
    consentVersion = _is.ColumnString(
      'consentVersion',
      this,
    );
  }

  late final MedicalReportUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  late final _is.ColumnString ownerId;

  /// Stable key for synthetic fixtures (idempotent seeding), else null.
  late final _is.ColumnString fixtureKey;

  late final _is.ColumnString title;

  /// e.g. `ultrasound`, `echocardiogram`, `lab_panel`, `unknown`.
  late final _is.ColumnString reportType;

  /// Date written on the report; null when not stated.
  late final _is.ColumnDateTime reportDate;

  /// `reported` | `missing` (then UI sorts by upload date, labeled as such).
  late final _is.ColumnString reportDateStatus;

  late final _is.ColumnDateTime uploadedAt;

  /// Private storage key (never a public URL).
  late final _is.ColumnString storagePath;

  late final _is.ColumnString mimeType;

  late final _is.ColumnInt fileSizeBytes;

  late final _is.ColumnString sha256;

  /// selected | uploading | uploaded | analyzing | needs_review | confirmed
  /// | scene_ready | unsupported_text_only | failed
  late final _is.ColumnString processingStatus;

  /// `synthetic_fixture` | `upload`.
  late final _is.ColumnString source;

  /// Extraction adapter that produced the draft, e.g. `mock-v1`, `gemini`.
  late final _is.ColumnString extractionAdapter;

  late final _is.ColumnString extractionVersion;

  /// Plain-text body when available (fixtures / extracted text).
  late final _is.ColumnString sourceText;

  late final _is.ColumnBool isSynthetic;

  /// Version of the AI-processing notice the user accepted before upload
  /// (`synthetic-fixture` for bundled demo reports).
  late final _is.ColumnString consentVersion;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    ownerId,
    fixtureKey,
    title,
    reportType,
    reportDate,
    reportDateStatus,
    uploadedAt,
    storagePath,
    mimeType,
    fileSizeBytes,
    sha256,
    processingStatus,
    source,
    extractionAdapter,
    extractionVersion,
    sourceText,
    isSynthetic,
    consentVersion,
  ];
}

class MedicalReportInclude extends _is.IncludeObject {
  MedicalReportInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MedicalReport.t;
}

class MedicalReportIncludeList extends _is.IncludeList {
  MedicalReportIncludeList._({
    _is.WhereExpressionBuilder<MedicalReportTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MedicalReport.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MedicalReport.t;
}

class MedicalReportRepository {
  const MedicalReportRepository._();

  /// Returns a list of [MedicalReport]s matching the given query parameters.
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
  Future<List<MedicalReport>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MedicalReport>(
      where: where?.call(MedicalReport.t),
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MedicalReport]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MedicalReport.t`.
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
  _ida.Stream<List<MedicalReport>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalReportTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MedicalReport>(
      where: where?.call(MedicalReport.t),
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MedicalReport] matching the given query parameters.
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
  Future<MedicalReport?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalReportTable>? where,
    int? offset,
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MedicalReport>(
      where: where?.call(MedicalReport.t),
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MedicalReport] by its [id] or null if no such row exists.
  Future<MedicalReport?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MedicalReport>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MedicalReport]s in the list and returns the inserted rows.
  ///
  /// The returned [MedicalReport]s will have their `id` fields set.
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
  Future<List<MedicalReport>> insert(
    _is.DatabaseSession session,
    List<MedicalReport> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MedicalReport>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MedicalReport] and returns the inserted row.
  ///
  /// The returned [MedicalReport] will have its `id` field set.
  Future<MedicalReport> insertRow(
    _is.DatabaseSession session,
    MedicalReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MedicalReport>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MedicalReport]s in the list and returns the resulting rows.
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
  /// The returned [MedicalReport]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalReport>> upsert(
    _is.DatabaseSession session,
    List<MedicalReport> rows, {
    required _is.ColumnSelections<MedicalReportTable> conflictColumns,
    _is.ColumnSelections<MedicalReportTable>? updateColumns,
    _is.WhereExpressionBuilder<MedicalReportTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MedicalReport>(
      rows,
      conflictColumns: conflictColumns(MedicalReport.t),
      updateColumns: updateColumns?.call(MedicalReport.t),
      updateWhere: updateWhere?.call(MedicalReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MedicalReport] and returns the resulting row.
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
  /// The returned [MedicalReport] will have its `id` field set.
  Future<MedicalReport?> upsertRow(
    _is.DatabaseSession session,
    MedicalReport row, {
    required _is.ColumnSelections<MedicalReportTable> conflictColumns,
    _is.ColumnSelections<MedicalReportTable>? updateColumns,
    _is.WhereExpressionBuilder<MedicalReportTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MedicalReport>(
      row,
      conflictColumns: conflictColumns(MedicalReport.t),
      updateColumns: updateColumns?.call(MedicalReport.t),
      updateWhere: updateWhere?.call(MedicalReport.t),
      transaction: transaction,
    );
  }

  /// Updates all [MedicalReport]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalReport>> update(
    _is.DatabaseSession session,
    List<MedicalReport> rows, {
    _is.ColumnSelections<MedicalReportTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MedicalReport>(
      rows,
      columns: columns?.call(MedicalReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MedicalReport]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MedicalReport> updateRow(
    _is.DatabaseSession session,
    MedicalReport row, {
    _is.ColumnSelections<MedicalReportTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MedicalReport>(
      row,
      columns: columns?.call(MedicalReport.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MedicalReport] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MedicalReport?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MedicalReportUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MedicalReport>(
      id,
      columnValues: columnValues(MedicalReport.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MedicalReport]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicalReport>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MedicalReportUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<MedicalReportTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MedicalReport>(
      columnValues: columnValues(MedicalReport.t.updateTable),
      where: where(MedicalReport.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MedicalReport]s in the list and returns the deleted rows.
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
  Future<List<MedicalReport>> delete(
    _is.DatabaseSession session,
    List<MedicalReport> rows, {
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MedicalReport>(
      rows,
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MedicalReport].
  Future<MedicalReport> deleteRow(
    _is.DatabaseSession session,
    MedicalReport row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MedicalReport>(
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
  Future<List<MedicalReport>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MedicalReportTable> where,
    _is.OrderByBuilder<MedicalReportTable>? orderBy,
    _is.OrderByListBuilder<MedicalReportTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MedicalReport>(
      where: where(MedicalReport.t),
      orderBy: orderBy?.call(MedicalReport.t),
      orderByList: orderByList?.call(MedicalReport.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicalReportTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MedicalReport>(
      where: where?.call(MedicalReport.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MedicalReport] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MedicalReportTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MedicalReport>(
      where: where(MedicalReport.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
