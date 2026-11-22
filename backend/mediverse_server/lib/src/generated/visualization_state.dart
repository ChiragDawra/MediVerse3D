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

/// Persisted scene state for one report, following contracts/scene.v1.json.
abstract class VisualizationState
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VisualizationState._({
    this.id,
    required this.reportId,
    required this.patientId,
    required this.sceneId,
    required this.schemaVersion,
    this.organ,
    required this.parametersJson,
    required this.evidenceFindingIds,
    required this.labels,
    required this.warnings,
    required this.illustrative,
    required this.createdAt,
  });

  factory VisualizationState({
    int? id,
    required int reportId,
    required int patientId,
    required String sceneId,
    required String schemaVersion,
    String? organ,
    required String parametersJson,
    required List<String> evidenceFindingIds,
    required List<String> labels,
    required List<String> warnings,
    required bool illustrative,
    required DateTime createdAt,
  }) = _VisualizationStateImpl;

  factory VisualizationState.fromJson(Map<String, dynamic> jsonSerialization) {
    return VisualizationState(
      id: jsonSerialization['id'] as int?,
      reportId: jsonSerialization['reportId'] as int,
      patientId: jsonSerialization['patientId'] as int,
      sceneId: jsonSerialization['sceneId'] as String,
      schemaVersion: jsonSerialization['schemaVersion'] as String,
      organ: jsonSerialization['organ'] as String?,
      parametersJson: jsonSerialization['parametersJson'] as String,
      evidenceFindingIds: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['evidenceFindingIds'],
      ),
      labels: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['labels'],
      ),
      warnings: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['warnings'],
      ),
      illustrative: _is.BoolJsonExtension.fromJson(
        jsonSerialization['illustrative'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = VisualizationStateTable();

  static const db = VisualizationStateRepository._();

  @override
  int? id;

  int reportId;

  int patientId;

  String sceneId;

  String schemaVersion;

  String? organ;

  /// JSON object of string parameters (see scene contract).
  String parametersJson;

  List<String> evidenceFindingIds;

  List<String> labels;

  List<String> warnings;

  bool illustrative;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VisualizationState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VisualizationState copyWith({
    int? id,
    int? reportId,
    int? patientId,
    String? sceneId,
    String? schemaVersion,
    String? organ,
    String? parametersJson,
    List<String>? evidenceFindingIds,
    List<String>? labels,
    List<String>? warnings,
    bool? illustrative,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VisualizationState',
      if (id != null) 'id': id,
      'reportId': reportId,
      'patientId': patientId,
      'sceneId': sceneId,
      'schemaVersion': schemaVersion,
      if (organ != null) 'organ': organ,
      'parametersJson': parametersJson,
      'evidenceFindingIds': evidenceFindingIds.toJson(),
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'illustrative': illustrative,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VisualizationState',
      if (id != null) 'id': id,
      'reportId': reportId,
      'patientId': patientId,
      'sceneId': sceneId,
      'schemaVersion': schemaVersion,
      if (organ != null) 'organ': organ,
      'parametersJson': parametersJson,
      'evidenceFindingIds': evidenceFindingIds.toJson(),
      'labels': labels.toJson(),
      'warnings': warnings.toJson(),
      'illustrative': illustrative,
      'createdAt': createdAt.toJson(),
    };
  }

  static VisualizationStateInclude include() {
    return VisualizationStateInclude._();
  }

  static VisualizationStateIncludeList includeList({
    _is.WhereExpressionBuilder<VisualizationStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    VisualizationStateInclude? include,
  }) {
    return VisualizationStateIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VisualizationStateImpl extends VisualizationState {
  _VisualizationStateImpl({
    int? id,
    required int reportId,
    required int patientId,
    required String sceneId,
    required String schemaVersion,
    String? organ,
    required String parametersJson,
    required List<String> evidenceFindingIds,
    required List<String> labels,
    required List<String> warnings,
    required bool illustrative,
    required DateTime createdAt,
  }) : super._(
         id: id,
         reportId: reportId,
         patientId: patientId,
         sceneId: sceneId,
         schemaVersion: schemaVersion,
         organ: organ,
         parametersJson: parametersJson,
         evidenceFindingIds: evidenceFindingIds,
         labels: labels,
         warnings: warnings,
         illustrative: illustrative,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VisualizationState]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VisualizationState copyWith({
    Object? id = _Undefined,
    int? reportId,
    int? patientId,
    String? sceneId,
    String? schemaVersion,
    Object? organ = _Undefined,
    String? parametersJson,
    List<String>? evidenceFindingIds,
    List<String>? labels,
    List<String>? warnings,
    bool? illustrative,
    DateTime? createdAt,
  }) {
    return VisualizationState(
      id: id is int? ? id : this.id,
      reportId: reportId ?? this.reportId,
      patientId: patientId ?? this.patientId,
      sceneId: sceneId ?? this.sceneId,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      organ: organ is String? ? organ : this.organ,
      parametersJson: parametersJson ?? this.parametersJson,
      evidenceFindingIds:
          evidenceFindingIds ??
          this.evidenceFindingIds.map((e0) => e0).toList(),
      labels: labels ?? this.labels.map((e0) => e0).toList(),
      warnings: warnings ?? this.warnings.map((e0) => e0).toList(),
      illustrative: illustrative ?? this.illustrative,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class VisualizationStateUpdateTable
    extends _is.UpdateTable<VisualizationStateTable> {
  VisualizationStateUpdateTable(super.table);

  _is.ColumnValue<int, int> reportId(int value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> sceneId(String value) => _is.ColumnValue(
    table.sceneId,
    value,
  );

  _is.ColumnValue<String, String> schemaVersion(String value) =>
      _is.ColumnValue(
        table.schemaVersion,
        value,
      );

  _is.ColumnValue<String, String> organ(String? value) => _is.ColumnValue(
    table.organ,
    value,
  );

  _is.ColumnValue<String, String> parametersJson(String value) =>
      _is.ColumnValue(
        table.parametersJson,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> evidenceFindingIds(
    List<String> value,
  ) => _is.ColumnValue(
    table.evidenceFindingIds,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> labels(List<String> value) =>
      _is.ColumnValue(
        table.labels,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> warnings(List<String> value) =>
      _is.ColumnValue(
        table.warnings,
        value,
      );

  _is.ColumnValue<bool, bool> illustrative(bool value) => _is.ColumnValue(
    table.illustrative,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class VisualizationStateTable extends _is.Table<int?> {
  VisualizationStateTable({super.tableRelation})
    : super(tableName: 'visualization_state') {
    updateTable = VisualizationStateUpdateTable(this);
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    sceneId = _is.ColumnString(
      'sceneId',
      this,
    );
    schemaVersion = _is.ColumnString(
      'schemaVersion',
      this,
    );
    organ = _is.ColumnString(
      'organ',
      this,
    );
    parametersJson = _is.ColumnString(
      'parametersJson',
      this,
    );
    evidenceFindingIds = _is.ColumnSerializable<List<String>>(
      'evidenceFindingIds',
      this,
    );
    labels = _is.ColumnSerializable<List<String>>(
      'labels',
      this,
    );
    warnings = _is.ColumnSerializable<List<String>>(
      'warnings',
      this,
    );
    illustrative = _is.ColumnBool(
      'illustrative',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final VisualizationStateUpdateTable updateTable;

  late final _is.ColumnInt reportId;

  late final _is.ColumnInt patientId;

  late final _is.ColumnString sceneId;

  late final _is.ColumnString schemaVersion;

  late final _is.ColumnString organ;

  /// JSON object of string parameters (see scene contract).
  late final _is.ColumnString parametersJson;

  late final _is.ColumnSerializable<List<String>> evidenceFindingIds;

  late final _is.ColumnSerializable<List<String>> labels;

  late final _is.ColumnSerializable<List<String>> warnings;

  late final _is.ColumnBool illustrative;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    reportId,
    patientId,
    sceneId,
    schemaVersion,
    organ,
    parametersJson,
    evidenceFindingIds,
    labels,
    warnings,
    illustrative,
    createdAt,
  ];
}

class VisualizationStateInclude extends _is.IncludeObject {
  VisualizationStateInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VisualizationState.t;
}

class VisualizationStateIncludeList extends _is.IncludeList {
  VisualizationStateIncludeList._({
    _is.WhereExpressionBuilder<VisualizationStateTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VisualizationState.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VisualizationState.t;
}

class VisualizationStateRepository {
  const VisualizationStateRepository._();

  /// Returns a list of [VisualizationState]s matching the given query parameters.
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
  Future<List<VisualizationState>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisualizationStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VisualizationState>(
      where: where?.call(VisualizationState.t),
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VisualizationState]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VisualizationState.t`.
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
  _ida.Stream<List<VisualizationState>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisualizationStateTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VisualizationState>(
      where: where?.call(VisualizationState.t),
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VisualizationState] matching the given query parameters.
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
  Future<VisualizationState?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisualizationStateTable>? where,
    int? offset,
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VisualizationState>(
      where: where?.call(VisualizationState.t),
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VisualizationState] by its [id] or null if no such row exists.
  Future<VisualizationState?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VisualizationState>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VisualizationState]s in the list and returns the inserted rows.
  ///
  /// The returned [VisualizationState]s will have their `id` fields set.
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
  Future<List<VisualizationState>> insert(
    _is.DatabaseSession session,
    List<VisualizationState> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VisualizationState>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VisualizationState] and returns the inserted row.
  ///
  /// The returned [VisualizationState] will have its `id` field set.
  Future<VisualizationState> insertRow(
    _is.DatabaseSession session,
    VisualizationState row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VisualizationState>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VisualizationState]s in the list and returns the resulting rows.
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
  /// The returned [VisualizationState]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VisualizationState>> upsert(
    _is.DatabaseSession session,
    List<VisualizationState> rows, {
    required _is.ColumnSelections<VisualizationStateTable> conflictColumns,
    _is.ColumnSelections<VisualizationStateTable>? updateColumns,
    _is.WhereExpressionBuilder<VisualizationStateTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VisualizationState>(
      rows,
      conflictColumns: conflictColumns(VisualizationState.t),
      updateColumns: updateColumns?.call(VisualizationState.t),
      updateWhere: updateWhere?.call(VisualizationState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VisualizationState] and returns the resulting row.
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
  /// The returned [VisualizationState] will have its `id` field set.
  Future<VisualizationState?> upsertRow(
    _is.DatabaseSession session,
    VisualizationState row, {
    required _is.ColumnSelections<VisualizationStateTable> conflictColumns,
    _is.ColumnSelections<VisualizationStateTable>? updateColumns,
    _is.WhereExpressionBuilder<VisualizationStateTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VisualizationState>(
      row,
      conflictColumns: conflictColumns(VisualizationState.t),
      updateColumns: updateColumns?.call(VisualizationState.t),
      updateWhere: updateWhere?.call(VisualizationState.t),
      transaction: transaction,
    );
  }

  /// Updates all [VisualizationState]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VisualizationState>> update(
    _is.DatabaseSession session,
    List<VisualizationState> rows, {
    _is.ColumnSelections<VisualizationStateTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VisualizationState>(
      rows,
      columns: columns?.call(VisualizationState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VisualizationState]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VisualizationState> updateRow(
    _is.DatabaseSession session,
    VisualizationState row, {
    _is.ColumnSelections<VisualizationStateTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VisualizationState>(
      row,
      columns: columns?.call(VisualizationState.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VisualizationState] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VisualizationState?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VisualizationStateUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VisualizationState>(
      id,
      columnValues: columnValues(VisualizationState.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VisualizationState]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VisualizationState>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VisualizationStateUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<VisualizationStateTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VisualizationState>(
      columnValues: columnValues(VisualizationState.t.updateTable),
      where: where(VisualizationState.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VisualizationState]s in the list and returns the deleted rows.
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
  Future<List<VisualizationState>> delete(
    _is.DatabaseSession session,
    List<VisualizationState> rows, {
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VisualizationState>(
      rows,
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VisualizationState].
  Future<VisualizationState> deleteRow(
    _is.DatabaseSession session,
    VisualizationState row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VisualizationState>(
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
  Future<List<VisualizationState>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VisualizationStateTable> where,
    _is.OrderByBuilder<VisualizationStateTable>? orderBy,
    _is.OrderByListBuilder<VisualizationStateTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VisualizationState>(
      where: where(VisualizationState.t),
      orderBy: orderBy?.call(VisualizationState.t),
      orderByList: orderByList?.call(VisualizationState.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VisualizationStateTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VisualizationState>(
      where: where?.call(VisualizationState.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VisualizationState] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VisualizationStateTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VisualizationState>(
      where: where(VisualizationState.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
