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

/// One question/answer turn of the grounded explainer (PRD F4, 13.1).
abstract class GuidanceMessage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  GuidanceMessage._({
    this.id,
    required this.ownerId,
    required this.reportId,
    required this.role,
    required this.text,
    required this.findingKeys,
    required this.createdAt,
  });

  factory GuidanceMessage({
    int? id,
    required String ownerId,
    required int reportId,
    required String role,
    required String text,
    required List<String> findingKeys,
    required DateTime createdAt,
  }) = _GuidanceMessageImpl;

  factory GuidanceMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return GuidanceMessage(
      id: jsonSerialization['id'] as int?,
      ownerId: jsonSerialization['ownerId'] as String,
      reportId: jsonSerialization['reportId'] as int,
      role: jsonSerialization['role'] as String,
      text: jsonSerialization['text'] as String,
      findingKeys: _in4hdkgn.Protocol().deserialize<List<String>>(
        jsonSerialization['findingKeys'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = GuidanceMessageTable();

  static const db = GuidanceMessageRepository._();

  @override
  int? id;

  String ownerId;

  int reportId;

  /// `user` | `assistant`
  String role;

  String text;

  /// Finding keys the answer cites (assistant turns).
  List<String> findingKeys;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [GuidanceMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  GuidanceMessage copyWith({
    int? id,
    String? ownerId,
    int? reportId,
    String? role,
    String? text,
    List<String>? findingKeys,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'GuidanceMessage',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'reportId': reportId,
      'role': role,
      'text': text,
      'findingKeys': findingKeys.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'GuidanceMessage',
      if (id != null) 'id': id,
      'ownerId': ownerId,
      'reportId': reportId,
      'role': role,
      'text': text,
      'findingKeys': findingKeys.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static GuidanceMessageInclude include() {
    return GuidanceMessageInclude._();
  }

  static GuidanceMessageIncludeList includeList({
    _is.WhereExpressionBuilder<GuidanceMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    GuidanceMessageInclude? include,
  }) {
    return GuidanceMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _GuidanceMessageImpl extends GuidanceMessage {
  _GuidanceMessageImpl({
    int? id,
    required String ownerId,
    required int reportId,
    required String role,
    required String text,
    required List<String> findingKeys,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ownerId: ownerId,
         reportId: reportId,
         role: role,
         text: text,
         findingKeys: findingKeys,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [GuidanceMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  GuidanceMessage copyWith({
    Object? id = _Undefined,
    String? ownerId,
    int? reportId,
    String? role,
    String? text,
    List<String>? findingKeys,
    DateTime? createdAt,
  }) {
    return GuidanceMessage(
      id: id is int? ? id : this.id,
      ownerId: ownerId ?? this.ownerId,
      reportId: reportId ?? this.reportId,
      role: role ?? this.role,
      text: text ?? this.text,
      findingKeys: findingKeys ?? this.findingKeys.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class GuidanceMessageUpdateTable extends _is.UpdateTable<GuidanceMessageTable> {
  GuidanceMessageUpdateTable(super.table);

  _is.ColumnValue<String, String> ownerId(String value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<int, int> reportId(int value) => _is.ColumnValue(
    table.reportId,
    value,
  );

  _is.ColumnValue<String, String> role(String value) => _is.ColumnValue(
    table.role,
    value,
  );

  _is.ColumnValue<String, String> text(String value) => _is.ColumnValue(
    table.text,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> findingKeys(List<String> value) =>
      _is.ColumnValue(
        table.findingKeys,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class GuidanceMessageTable extends _is.Table<int?> {
  GuidanceMessageTable({super.tableRelation})
    : super(tableName: 'guidance_message') {
    updateTable = GuidanceMessageUpdateTable(this);
    ownerId = _is.ColumnString(
      'ownerId',
      this,
    );
    reportId = _is.ColumnInt(
      'reportId',
      this,
    );
    role = _is.ColumnString(
      'role',
      this,
    );
    text = _is.ColumnString(
      'text',
      this,
    );
    findingKeys = _is.ColumnSerializable<List<String>>(
      'findingKeys',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final GuidanceMessageUpdateTable updateTable;

  late final _is.ColumnString ownerId;

  late final _is.ColumnInt reportId;

  /// `user` | `assistant`
  late final _is.ColumnString role;

  late final _is.ColumnString text;

  /// Finding keys the answer cites (assistant turns).
  late final _is.ColumnSerializable<List<String>> findingKeys;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ownerId,
    reportId,
    role,
    text,
    findingKeys,
    createdAt,
  ];
}

class GuidanceMessageInclude extends _is.IncludeObject {
  GuidanceMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => GuidanceMessage.t;
}

class GuidanceMessageIncludeList extends _is.IncludeList {
  GuidanceMessageIncludeList._({
    _is.WhereExpressionBuilder<GuidanceMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(GuidanceMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => GuidanceMessage.t;
}

class GuidanceMessageRepository {
  const GuidanceMessageRepository._();

  /// Returns a list of [GuidanceMessage]s matching the given query parameters.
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
  Future<List<GuidanceMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<GuidanceMessage>(
      where: where?.call(GuidanceMessage.t),
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [GuidanceMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `GuidanceMessage.t`.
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
  _ida.Stream<List<GuidanceMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<GuidanceMessage>(
      where: where?.call(GuidanceMessage.t),
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [GuidanceMessage] matching the given query parameters.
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
  Future<GuidanceMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<GuidanceMessage>(
      where: where?.call(GuidanceMessage.t),
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [GuidanceMessage] by its [id] or null if no such row exists.
  Future<GuidanceMessage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<GuidanceMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [GuidanceMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [GuidanceMessage]s will have their `id` fields set.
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
  Future<List<GuidanceMessage>> insert(
    _is.DatabaseSession session,
    List<GuidanceMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<GuidanceMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [GuidanceMessage] and returns the inserted row.
  ///
  /// The returned [GuidanceMessage] will have its `id` field set.
  Future<GuidanceMessage> insertRow(
    _is.DatabaseSession session,
    GuidanceMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<GuidanceMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [GuidanceMessage]s in the list and returns the resulting rows.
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
  /// The returned [GuidanceMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuidanceMessage>> upsert(
    _is.DatabaseSession session,
    List<GuidanceMessage> rows, {
    required _is.ColumnSelections<GuidanceMessageTable> conflictColumns,
    _is.ColumnSelections<GuidanceMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<GuidanceMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<GuidanceMessage>(
      rows,
      conflictColumns: conflictColumns(GuidanceMessage.t),
      updateColumns: updateColumns?.call(GuidanceMessage.t),
      updateWhere: updateWhere?.call(GuidanceMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [GuidanceMessage] and returns the resulting row.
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
  /// The returned [GuidanceMessage] will have its `id` field set.
  Future<GuidanceMessage?> upsertRow(
    _is.DatabaseSession session,
    GuidanceMessage row, {
    required _is.ColumnSelections<GuidanceMessageTable> conflictColumns,
    _is.ColumnSelections<GuidanceMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<GuidanceMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<GuidanceMessage>(
      row,
      conflictColumns: conflictColumns(GuidanceMessage.t),
      updateColumns: updateColumns?.call(GuidanceMessage.t),
      updateWhere: updateWhere?.call(GuidanceMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [GuidanceMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuidanceMessage>> update(
    _is.DatabaseSession session,
    List<GuidanceMessage> rows, {
    _is.ColumnSelections<GuidanceMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<GuidanceMessage>(
      rows,
      columns: columns?.call(GuidanceMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [GuidanceMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<GuidanceMessage> updateRow(
    _is.DatabaseSession session,
    GuidanceMessage row, {
    _is.ColumnSelections<GuidanceMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<GuidanceMessage>(
      row,
      columns: columns?.call(GuidanceMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [GuidanceMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<GuidanceMessage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<GuidanceMessageUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<GuidanceMessage>(
      id,
      columnValues: columnValues(GuidanceMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [GuidanceMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<GuidanceMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<GuidanceMessageUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<GuidanceMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<GuidanceMessage>(
      columnValues: columnValues(GuidanceMessage.t.updateTable),
      where: where(GuidanceMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [GuidanceMessage]s in the list and returns the deleted rows.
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
  Future<List<GuidanceMessage>> delete(
    _is.DatabaseSession session,
    List<GuidanceMessage> rows, {
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<GuidanceMessage>(
      rows,
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [GuidanceMessage].
  Future<GuidanceMessage> deleteRow(
    _is.DatabaseSession session,
    GuidanceMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<GuidanceMessage>(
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
  Future<List<GuidanceMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuidanceMessageTable> where,
    _is.OrderByBuilder<GuidanceMessageTable>? orderBy,
    _is.OrderByListBuilder<GuidanceMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<GuidanceMessage>(
      where: where(GuidanceMessage.t),
      orderBy: orderBy?.call(GuidanceMessage.t),
      orderByList: orderByList?.call(GuidanceMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<GuidanceMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<GuidanceMessage>(
      where: where?.call(GuidanceMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [GuidanceMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<GuidanceMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<GuidanceMessage>(
      where: where(GuidanceMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
