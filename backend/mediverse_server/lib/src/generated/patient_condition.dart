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

/// A condition row copied verbatim from Synthea `conditions.csv`.
abstract class PatientCondition
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PatientCondition._({
    this.id,
    required this.patientId,
    required this.startDate,
    this.stopDate,
    required this.codeSystem,
    required this.code,
    required this.description,
    this.encounterId,
    required this.source,
  });

  factory PatientCondition({
    int? id,
    required int patientId,
    required DateTime startDate,
    DateTime? stopDate,
    required String codeSystem,
    required String code,
    required String description,
    String? encounterId,
    required String source,
  }) = _PatientConditionImpl;

  factory PatientCondition.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientCondition(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      startDate: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      stopDate: jsonSerialization['stopDate'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['stopDate']),
      codeSystem: jsonSerialization['codeSystem'] as String,
      code: jsonSerialization['code'] as String,
      description: jsonSerialization['description'] as String,
      encounterId: jsonSerialization['encounterId'] as String?,
      source: jsonSerialization['source'] as String,
    );
  }

  static final t = PatientConditionTable();

  static const db = PatientConditionRepository._();

  @override
  int? id;

  int patientId;

  DateTime startDate;

  DateTime? stopDate;

  String codeSystem;

  String code;

  String description;

  String? encounterId;

  String source;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PatientCondition]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PatientCondition copyWith({
    int? id,
    int? patientId,
    DateTime? startDate,
    DateTime? stopDate = const _is.$UndefinedDateTime(),
    String? codeSystem,
    String? code,
    String? description,
    String? encounterId,
    String? source,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientCondition',
      if (id != null) 'id': id,
      'patientId': patientId,
      'startDate': startDate.toJson(),
      if (stopDate != null) 'stopDate': stopDate?.toJson(),
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (encounterId != null) 'encounterId': encounterId,
      'source': source,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientCondition',
      if (id != null) 'id': id,
      'patientId': patientId,
      'startDate': startDate.toJson(),
      if (stopDate != null) 'stopDate': stopDate?.toJson(),
      'codeSystem': codeSystem,
      'code': code,
      'description': description,
      if (encounterId != null) 'encounterId': encounterId,
      'source': source,
    };
  }

  static PatientConditionInclude include() {
    return PatientConditionInclude._();
  }

  static PatientConditionIncludeList includeList({
    _is.WhereExpressionBuilder<PatientConditionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    PatientConditionInclude? include,
  }) {
    return PatientConditionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientConditionImpl extends PatientCondition {
  _PatientConditionImpl({
    int? id,
    required int patientId,
    required DateTime startDate,
    DateTime? stopDate,
    required String codeSystem,
    required String code,
    required String description,
    String? encounterId,
    required String source,
  }) : super._(
         id: id,
         patientId: patientId,
         startDate: startDate,
         stopDate: stopDate,
         codeSystem: codeSystem,
         code: code,
         description: description,
         encounterId: encounterId,
         source: source,
       );

  /// Returns a shallow copy of this [PatientCondition]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PatientCondition copyWith({
    Object? id = _Undefined,
    int? patientId,
    DateTime? startDate,
    DateTime? stopDate = const _is.$UndefinedDateTime(),
    String? codeSystem,
    String? code,
    String? description,
    Object? encounterId = _Undefined,
    String? source,
  }) {
    return PatientCondition(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      startDate: startDate ?? this.startDate,
      stopDate: stopDate is _is.UndefinedSentinel ? this.stopDate : stopDate,
      codeSystem: codeSystem ?? this.codeSystem,
      code: code ?? this.code,
      description: description ?? this.description,
      encounterId: encounterId is String? ? encounterId : this.encounterId,
      source: source ?? this.source,
    );
  }
}

class PatientConditionUpdateTable
    extends _is.UpdateTable<PatientConditionTable> {
  PatientConditionUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> startDate(DateTime value) =>
      _is.ColumnValue(
        table.startDate,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> stopDate(DateTime? value) =>
      _is.ColumnValue(
        table.stopDate,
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

  _is.ColumnValue<String, String> encounterId(String? value) => _is.ColumnValue(
    table.encounterId,
    value,
  );

  _is.ColumnValue<String, String> source(String value) => _is.ColumnValue(
    table.source,
    value,
  );
}

class PatientConditionTable extends _is.Table<int?> {
  PatientConditionTable({super.tableRelation})
    : super(tableName: 'patient_condition') {
    updateTable = PatientConditionUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    startDate = _is.ColumnDateTime(
      'startDate',
      this,
    );
    stopDate = _is.ColumnDateTime(
      'stopDate',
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
    encounterId = _is.ColumnString(
      'encounterId',
      this,
    );
    source = _is.ColumnString(
      'source',
      this,
    );
  }

  late final PatientConditionUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  late final _is.ColumnDateTime startDate;

  late final _is.ColumnDateTime stopDate;

  late final _is.ColumnString codeSystem;

  late final _is.ColumnString code;

  late final _is.ColumnString description;

  late final _is.ColumnString encounterId;

  late final _is.ColumnString source;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    startDate,
    stopDate,
    codeSystem,
    code,
    description,
    encounterId,
    source,
  ];
}

class PatientConditionInclude extends _is.IncludeObject {
  PatientConditionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PatientCondition.t;
}

class PatientConditionIncludeList extends _is.IncludeList {
  PatientConditionIncludeList._({
    _is.WhereExpressionBuilder<PatientConditionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PatientCondition.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PatientCondition.t;
}

class PatientConditionRepository {
  const PatientConditionRepository._();

  /// Returns a list of [PatientCondition]s matching the given query parameters.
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
  Future<List<PatientCondition>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientConditionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PatientCondition>(
      where: where?.call(PatientCondition.t),
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PatientCondition]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PatientCondition.t`.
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
  _ida.Stream<List<PatientCondition>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientConditionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PatientCondition>(
      where: where?.call(PatientCondition.t),
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PatientCondition] matching the given query parameters.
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
  Future<PatientCondition?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientConditionTable>? where,
    int? offset,
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PatientCondition>(
      where: where?.call(PatientCondition.t),
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PatientCondition] by its [id] or null if no such row exists.
  Future<PatientCondition?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PatientCondition>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PatientCondition]s in the list and returns the inserted rows.
  ///
  /// The returned [PatientCondition]s will have their `id` fields set.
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
  Future<List<PatientCondition>> insert(
    _is.DatabaseSession session,
    List<PatientCondition> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PatientCondition>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PatientCondition] and returns the inserted row.
  ///
  /// The returned [PatientCondition] will have its `id` field set.
  Future<PatientCondition> insertRow(
    _is.DatabaseSession session,
    PatientCondition row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PatientCondition>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PatientCondition]s in the list and returns the resulting rows.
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
  /// The returned [PatientCondition]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientCondition>> upsert(
    _is.DatabaseSession session,
    List<PatientCondition> rows, {
    required _is.ColumnSelections<PatientConditionTable> conflictColumns,
    _is.ColumnSelections<PatientConditionTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientConditionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PatientCondition>(
      rows,
      conflictColumns: conflictColumns(PatientCondition.t),
      updateColumns: updateColumns?.call(PatientCondition.t),
      updateWhere: updateWhere?.call(PatientCondition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PatientCondition] and returns the resulting row.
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
  /// The returned [PatientCondition] will have its `id` field set.
  Future<PatientCondition?> upsertRow(
    _is.DatabaseSession session,
    PatientCondition row, {
    required _is.ColumnSelections<PatientConditionTable> conflictColumns,
    _is.ColumnSelections<PatientConditionTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientConditionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PatientCondition>(
      row,
      conflictColumns: conflictColumns(PatientCondition.t),
      updateColumns: updateColumns?.call(PatientCondition.t),
      updateWhere: updateWhere?.call(PatientCondition.t),
      transaction: transaction,
    );
  }

  /// Updates all [PatientCondition]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientCondition>> update(
    _is.DatabaseSession session,
    List<PatientCondition> rows, {
    _is.ColumnSelections<PatientConditionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PatientCondition>(
      rows,
      columns: columns?.call(PatientCondition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PatientCondition]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PatientCondition> updateRow(
    _is.DatabaseSession session,
    PatientCondition row, {
    _is.ColumnSelections<PatientConditionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PatientCondition>(
      row,
      columns: columns?.call(PatientCondition.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PatientCondition] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PatientCondition?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PatientConditionUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PatientCondition>(
      id,
      columnValues: columnValues(PatientCondition.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PatientCondition]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientCondition>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PatientConditionUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PatientConditionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PatientCondition>(
      columnValues: columnValues(PatientCondition.t.updateTable),
      where: where(PatientCondition.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PatientCondition]s in the list and returns the deleted rows.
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
  Future<List<PatientCondition>> delete(
    _is.DatabaseSession session,
    List<PatientCondition> rows, {
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PatientCondition>(
      rows,
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PatientCondition].
  Future<PatientCondition> deleteRow(
    _is.DatabaseSession session,
    PatientCondition row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PatientCondition>(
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
  Future<List<PatientCondition>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientConditionTable> where,
    _is.OrderByBuilder<PatientConditionTable>? orderBy,
    _is.OrderByListBuilder<PatientConditionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PatientCondition>(
      where: where(PatientCondition.t),
      orderBy: orderBy?.call(PatientCondition.t),
      orderByList: orderByList?.call(PatientCondition.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientConditionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PatientCondition>(
      where: where?.call(PatientCondition.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PatientCondition] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientConditionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PatientCondition>(
      where: where(PatientCondition.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
