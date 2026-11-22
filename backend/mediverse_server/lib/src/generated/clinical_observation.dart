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

/// A dated laboratory or vital-sign observation copied verbatim from Synthea
/// `observations.csv`. These are NOT imaging or pathology reports and must
/// never drive disease-specific 3D overlays on their own.
abstract class ClinicalObservation
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ClinicalObservation._({
    this.id,
    required this.patientId,
    required this.observedAt,
    this.category,
    required this.codeSystem,
    required this.code,
    required this.description,
    this.valueNumeric,
    required this.valueText,
    this.unit,
    this.encounterId,
    this.encounterClass,
    this.encounterDescription,
    required this.source,
  });

  factory ClinicalObservation({
    int? id,
    required int patientId,
    required DateTime observedAt,
    String? category,
    required String codeSystem,
    required String code,
    required String description,
    double? valueNumeric,
    required String valueText,
    String? unit,
    String? encounterId,
    String? encounterClass,
    String? encounterDescription,
    required String source,
  }) = _ClinicalObservationImpl;

  factory ClinicalObservation.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClinicalObservation(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      observedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['observedAt'],
      ),
      category: jsonSerialization['category'] as String?,
      codeSystem: jsonSerialization['codeSystem'] as String,
      code: jsonSerialization['code'] as String,
      description: jsonSerialization['description'] as String,
      valueNumeric: (jsonSerialization['valueNumeric'] as num?)?.toDouble(),
      valueText: jsonSerialization['valueText'] as String,
      unit: jsonSerialization['unit'] as String?,
      encounterId: jsonSerialization['encounterId'] as String?,
      encounterClass: jsonSerialization['encounterClass'] as String?,
      encounterDescription:
          jsonSerialization['encounterDescription'] as String?,
      source: jsonSerialization['source'] as String,
    );
  }

  static final t = ClinicalObservationTable();

  static const db = ClinicalObservationRepository._();

  @override
  int? id;

  int patientId;

  /// Original observation date-time (Synthea DATE column, UTC).
  DateTime observedAt;

  /// Synthea CATEGORY, e.g. `laboratory`, `vital-signs`.
  String? category;

  String codeSystem;

  String code;

  String description;

  /// Numeric value when Synthea TYPE is `numeric`.
  double? valueNumeric;

  /// Raw VALUE text as found in the CSV.
  String valueText;

  String? unit;

  String? encounterId;

  String? encounterClass;

  String? encounterDescription;

  /// Provenance, e.g. `synthea:observations.csv`.
  String source;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ClinicalObservation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ClinicalObservation copyWith({
    int? id,
    int? patientId,
    DateTime? observedAt,
    String? category,
    String? codeSystem,
    String? code,
    String? description,
    double? valueNumeric,
    String? valueText,
    String? unit,
    String? encounterId,
    String? encounterClass,
    String? encounterDescription,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClinicalObservation',
      if (id != null) 'id': id,
      'patientId': patientId,
      'observedAt': observedAt.toJson(),
      if (category != null) 'category': category,
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      'valueText': valueText,
      if (unit != null) 'unit': unit,
      if (encounterId != null) 'encounterId': encounterId,
      if (encounterClass != null) 'encounterClass': encounterClass,
      if (encounterDescription != null)
        'encounterDescription': encounterDescription,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClinicalObservation',
      if (id != null) 'id': id,
      'patientId': patientId,
      'observedAt': observedAt.toJson(),
      if (category != null) 'category': category,
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (valueNumeric != null) 'valueNumeric': valueNumeric,
      'valueText': valueText,
      if (unit != null) 'unit': unit,
      if (encounterId != null) 'encounterId': encounterId,
      if (encounterClass != null) 'encounterClass': encounterClass,
      if (encounterDescription != null)
        'encounterDescription': encounterDescription,
      'source': source,
    };
  }

  static ClinicalObservationInclude include() {
    return ClinicalObservationInclude._();
  }

  static ClinicalObservationIncludeList includeList({
    _is.WhereExpressionBuilder<ClinicalObservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    ClinicalObservationInclude? include,
  }) {
    return ClinicalObservationIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClinicalObservationImpl extends ClinicalObservation {
  _ClinicalObservationImpl({
    int? id,
    required int patientId,
    required DateTime observedAt,
    String? category,
    required String codeSystem,
    required String code,
    required String description,
    double? valueNumeric,
    required String valueText,
    String? unit,
    String? encounterId,
    String? encounterClass,
    String? encounterDescription,
    required String source,
  }) : super._(
         id: id,
         patientId: patientId,
         observedAt: observedAt,
         category: category,
         codeSystem: codeSystem,
         code: code,
         description: description,
         valueNumeric: valueNumeric,
         valueText: valueText,
         unit: unit,
         encounterId: encounterId,
         encounterClass: encounterClass,
         encounterDescription: encounterDescription,
         source: source,
       );

  /// Returns a shallow copy of this [ClinicalObservation]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ClinicalObservation copyWith({
    Object? id = _Undefined,
    int? patientId,
    DateTime? observedAt,
    Object? category = _Undefined,
    String? codeSystem,
    String? code,
    String? description,
    Object? valueNumeric = _Undefined,
    String? valueText,
    Object? unit = _Undefined,
    Object? encounterId = _Undefined,
    Object? encounterClass = _Undefined,
    Object? encounterDescription = _Undefined,
    String? source,
  }) {
    return ClinicalObservation(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      observedAt: observedAt ?? this.observedAt,
      category: category is String? ? category : this.category,
      codeSystem: codeSystem ?? this.codeSystem,
      code: code ?? this.code,
      description: description ?? this.description,
      valueNumeric: valueNumeric is double? ? valueNumeric : this.valueNumeric,
      valueText: valueText ?? this.valueText,
      unit: unit is String? ? unit : this.unit,
      encounterId: encounterId is String? ? encounterId : this.encounterId,
      encounterClass: encounterClass is String?
          ? encounterClass
          : this.encounterClass,
      encounterDescription: encounterDescription is String?
          ? encounterDescription
          : this.encounterDescription,
      source: source ?? this.source,
    );
  }
}

class ClinicalObservationUpdateTable
    extends _is.UpdateTable<ClinicalObservationTable> {
  ClinicalObservationUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> observedAt(DateTime value) =>
      _is.ColumnValue(
        table.observedAt,
        value,
      );

  _is.ColumnValue<String, String> category(String? value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> codeSystem(String value) => _is.ColumnValue(
    table.codeSystem,
    value,
  );

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<double, double> valueNumeric(double? value) =>
      _is.ColumnValue(
        table.valueNumeric,
        value,
      );

  _is.ColumnValue<String, String> valueText(String value) => _is.ColumnValue(
    table.valueText,
    value,
  );

  _is.ColumnValue<String, String> unit(String? value) => _is.ColumnValue(
    table.unit,
    value,
  );

  _is.ColumnValue<String, String> encounterId(String? value) => _is.ColumnValue(
    table.encounterId,
    value,
  );

  _is.ColumnValue<String, String> encounterClass(String? value) =>
      _is.ColumnValue(
        table.encounterClass,
        value,
      );

  _is.ColumnValue<String, String> encounterDescription(String? value) =>
      _is.ColumnValue(
        table.encounterDescription,
        value,
      );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );
}

class ClinicalObservationTable extends _is.Table<int?> {
  ClinicalObservationTable({super.tableRelation})
    : super(tableName: 'clinical_observation') {
    updateTable = ClinicalObservationUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    observedAt = _is.ColumnDateTime(
      'observedAt',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    codeSystem = _is.ColumnString(
      'codeSystem',
      this,
    );
    code = _is.ColumnString(
      'code',
      this,
    );
    description = _is.ColumnString(
      'description',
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
    encounterId = _is.ColumnString(
      'encounterId',
      this,
    );
    encounterClass = _is.ColumnString(
      'encounterClass',
      this,
    );
    encounterDescription = _is.ColumnString(
      'encounterDescription',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
  }

  late final ClinicalObservationUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  /// Original observation date-time (Synthea DATE column, UTC).
  late final _is.ColumnDateTime observedAt;

  /// Synthea CATEGORY, e.g. `laboratory`, `vital-signs`.
  late final _is.ColumnString category;

  late final _is.ColumnString codeSystem;

  late final _is.ColumnString code;

  late final _is.ColumnString description;

  /// Numeric value when Synthea TYPE is `numeric`.
  late final _is.ColumnDouble valueNumeric;

  /// Raw VALUE text as found in the CSV.
  late final _is.ColumnString valueText;

  late final _is.ColumnString unit;

  late final _is.ColumnString encounterId;

  late final _is.ColumnString encounterClass;

  late final _is.ColumnString encounterDescription;

  /// Provenance, e.g. `synthea:observations.csv`.
  late final _is.ColumnString source;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    observedAt,
    category,
    codeSystem,
    code,
    description,
    valueNumeric,
    valueText,
    unit,
    encounterId,
    encounterClass,
    encounterDescription,
    source,
  ];
}

class ClinicalObservationInclude extends _is.IncludeObject {
  ClinicalObservationInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ClinicalObservation.t;
}

class ClinicalObservationIncludeList extends _is.IncludeList {
  ClinicalObservationIncludeList._({
    _is.WhereExpressionBuilder<ClinicalObservationTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ClinicalObservation.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ClinicalObservation.t;
}

class ClinicalObservationRepository {
  const ClinicalObservationRepository._();

  /// Returns a list of [ClinicalObservation]s matching the given query parameters.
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
  Future<List<ClinicalObservation>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClinicalObservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ClinicalObservation>(
      where: where?.call(ClinicalObservation.t),
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ClinicalObservation]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ClinicalObservation.t`.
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
  _ida.Stream<List<ClinicalObservation>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClinicalObservationTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ClinicalObservation>(
      where: where?.call(ClinicalObservation.t),
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ClinicalObservation] matching the given query parameters.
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
  Future<ClinicalObservation?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClinicalObservationTable>? where,
    int? offset,
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ClinicalObservation>(
      where: where?.call(ClinicalObservation.t),
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ClinicalObservation] by its [id] or null if no such row exists.
  Future<ClinicalObservation?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ClinicalObservation>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ClinicalObservation]s in the list and returns the inserted rows.
  ///
  /// The returned [ClinicalObservation]s will have their `id` fields set.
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
  Future<List<ClinicalObservation>> insert(
    _is.DatabaseSession session,
    List<ClinicalObservation> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ClinicalObservation>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ClinicalObservation] and returns the inserted row.
  ///
  /// The returned [ClinicalObservation] will have its `id` field set.
  Future<ClinicalObservation> insertRow(
    _is.DatabaseSession session,
    ClinicalObservation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ClinicalObservation>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ClinicalObservation]s in the list and returns the resulting rows.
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
  /// The returned [ClinicalObservation]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClinicalObservation>> upsert(
    _is.DatabaseSession session,
    List<ClinicalObservation> rows, {
    required _is.ColumnSelections<ClinicalObservationTable> conflictColumns,
    _is.ColumnSelections<ClinicalObservationTable>? updateColumns,
    _is.WhereExpressionBuilder<ClinicalObservationTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ClinicalObservation>(
      rows,
      conflictColumns: conflictColumns(ClinicalObservation.t),
      updateColumns: updateColumns?.call(ClinicalObservation.t),
      updateWhere: updateWhere?.call(ClinicalObservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ClinicalObservation] and returns the resulting row.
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
  /// The returned [ClinicalObservation] will have its `id` field set.
  Future<ClinicalObservation?> upsertRow(
    _is.DatabaseSession session,
    ClinicalObservation row, {
    required _is.ColumnSelections<ClinicalObservationTable> conflictColumns,
    _is.ColumnSelections<ClinicalObservationTable>? updateColumns,
    _is.WhereExpressionBuilder<ClinicalObservationTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ClinicalObservation>(
      row,
      conflictColumns: conflictColumns(ClinicalObservation.t),
      updateColumns: updateColumns?.call(ClinicalObservation.t),
      updateWhere: updateWhere?.call(ClinicalObservation.t),
      transaction: transaction,
    );
  }

  /// Updates all [ClinicalObservation]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClinicalObservation>> update(
    _is.DatabaseSession session,
    List<ClinicalObservation> rows, {
    _is.ColumnSelections<ClinicalObservationTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ClinicalObservation>(
      rows,
      columns: columns?.call(ClinicalObservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ClinicalObservation]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ClinicalObservation> updateRow(
    _is.DatabaseSession session,
    ClinicalObservation row, {
    _is.ColumnSelections<ClinicalObservationTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ClinicalObservation>(
      row,
      columns: columns?.call(ClinicalObservation.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ClinicalObservation] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ClinicalObservation?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ClinicalObservationUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ClinicalObservation>(
      id,
      columnValues: columnValues(ClinicalObservation.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ClinicalObservation]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ClinicalObservation>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ClinicalObservationUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ClinicalObservationTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ClinicalObservation>(
      columnValues: columnValues(ClinicalObservation.t.updateTable),
      where: where(ClinicalObservation.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ClinicalObservation]s in the list and returns the deleted rows.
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
  Future<List<ClinicalObservation>> delete(
    _is.DatabaseSession session,
    List<ClinicalObservation> rows, {
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ClinicalObservation>(
      rows,
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ClinicalObservation].
  Future<ClinicalObservation> deleteRow(
    _is.DatabaseSession session,
    ClinicalObservation row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ClinicalObservation>(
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
  Future<List<ClinicalObservation>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClinicalObservationTable> where,
    _is.OrderByBuilder<ClinicalObservationTable>? orderBy,
    _is.OrderByListBuilder<ClinicalObservationTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ClinicalObservation>(
      where: where(ClinicalObservation.t),
      orderBy: orderBy?.call(ClinicalObservation.t),
      orderByList: orderByList?.call(ClinicalObservation.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ClinicalObservationTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ClinicalObservation>(
      where: where?.call(ClinicalObservation.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ClinicalObservation] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ClinicalObservationTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ClinicalObservation>(
      where: where(ClinicalObservation.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
