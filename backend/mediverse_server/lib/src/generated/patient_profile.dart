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

/// Editable personal details and measurements for a patient profile.
/// Never used to alter the 3D anatomy.
abstract class PatientProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PatientProfile._({
    this.id,
    required this.patientId,
    required this.ownerId,
    this.heightCm,
    this.weightKg,
    this.bloodGroup,
    this.conditions,
    this.allergies,
    required this.updatedAt,
  });

  factory PatientProfile({
    int? id,
    required int patientId,
    required String ownerId,
    double? heightCm,
    double? weightKg,
    String? bloodGroup,
    String? conditions,
    String? allergies,
    required DateTime updatedAt,
  }) = _PatientProfileImpl;

  factory PatientProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientProfile(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as int,
      ownerId: jsonSerialization['ownerId'] as String,
      heightCm: (jsonSerialization['heightCm'] as num?)?.toDouble(),
      weightKg: (jsonSerialization['weightKg'] as num?)?.toDouble(),
      bloodGroup: jsonSerialization['bloodGroup'] as String?,
      conditions: jsonSerialization['conditions'] as String?,
      allergies: jsonSerialization['allergies'] as String?,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = PatientProfileTable();

  static const db = PatientProfileRepository._();

  @override
  int? id;

  int patientId;

  String ownerId;

  double? heightCm;

  double? weightKg;

  String? bloodGroup;

  String? conditions;

  String? allergies;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PatientProfile copyWith({
    int? id,
    int? patientId,
    String? ownerId,
    double? heightCm,
    double? weightKg,
    String? bloodGroup,
    String? conditions,
    String? allergies,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (conditions != null) 'conditions': conditions,
      if (allergies != null) 'allergies': allergies,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'ownerId': ownerId,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (conditions != null) 'conditions': conditions,
      if (allergies != null) 'allergies': allergies,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PatientProfileInclude include() {
    return PatientProfileInclude._();
  }

  static PatientProfileIncludeList includeList({
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    PatientProfileInclude? include,
  }) {
    return PatientProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientProfileImpl extends PatientProfile {
  _PatientProfileImpl({
    int? id,
    required int patientId,
    required String ownerId,
    double? heightCm,
    double? weightKg,
    String? bloodGroup,
    String? conditions,
    String? allergies,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         ownerId: ownerId,
         heightCm: heightCm,
         weightKg: weightKg,
         bloodGroup: bloodGroup,
         conditions: conditions,
         allergies: allergies,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PatientProfile copyWith({
    Object? id = _Undefined,
    int? patientId,
    String? ownerId,
    Object? heightCm = _Undefined,
    Object? weightKg = _Undefined,
    Object? bloodGroup = _Undefined,
    Object? conditions = _Undefined,
    Object? allergies = _Undefined,
    DateTime? updatedAt,
  }) {
    return PatientProfile(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      ownerId: ownerId ?? this.ownerId,
      heightCm: heightCm is double? ? heightCm : this.heightCm,
      weightKg: weightKg is double? ? weightKg : this.weightKg,
      bloodGroup: bloodGroup is String? ? bloodGroup : this.bloodGroup,
      conditions: conditions is String? ? conditions : this.conditions,
      allergies: allergies is String? ? allergies : this.allergies,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PatientProfileUpdateTable extends _is.UpdateTable<PatientProfileTable> {
  PatientProfileUpdateTable(super.table);

  _is.ColumnValue<int, int> patientId(int value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> ownerId(String value) => _is.ColumnValue(
    table.ownerId,
    value,
  );

  _is.ColumnValue<double, double> heightCm(double? value) => _is.ColumnValue(
    table.heightCm,
    value,
  );

  _is.ColumnValue<double, double> weightKg(double? value) => _is.ColumnValue(
    table.weightKg,
    value,
  );

  _is.ColumnValue<String, String> bloodGroup(String? value) => _is.ColumnValue(
    table.bloodGroup,
    value,
  );

  _is.ColumnValue<String, String> conditions(String? value) => _is.ColumnValue(
    table.conditions,
    value,
  );

  _is.ColumnValue<String, String> allergies(String? value) => _is.ColumnValue(
    table.allergies,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PatientProfileTable extends _is.Table<int?> {
  PatientProfileTable({super.tableRelation})
    : super(tableName: 'patient_profile') {
    updateTable = PatientProfileUpdateTable(this);
    patientId = _is.ColumnInt(
      'patientId',
      this,
    );
    ownerId = _is.ColumnString(
      'ownerId',
      this,
    );
    heightCm = _is.ColumnDouble(
      'heightCm',
      this,
    );
    weightKg = _is.ColumnDouble(
      'weightKg',
      this,
    );
    bloodGroup = _is.ColumnString(
      'bloodGroup',
      this,
    );
    conditions = _is.ColumnString(
      'conditions',
      this,
    );
    allergies = _is.ColumnString(
      'allergies',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final PatientProfileUpdateTable updateTable;

  late final _is.ColumnInt patientId;

  late final _is.ColumnString ownerId;

  late final _is.ColumnDouble heightCm;

  late final _is.ColumnDouble weightKg;

  late final _is.ColumnString bloodGroup;

  late final _is.ColumnString conditions;

  late final _is.ColumnString allergies;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    ownerId,
    heightCm,
    weightKg,
    bloodGroup,
    conditions,
    allergies,
    updatedAt,
  ];
}

class PatientProfileInclude extends _is.IncludeObject {
  PatientProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PatientProfile.t;
}

class PatientProfileIncludeList extends _is.IncludeList {
  PatientProfileIncludeList._({
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PatientProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PatientProfile.t;
}

class PatientProfileRepository {
  const PatientProfileRepository._();

  /// Returns a list of [PatientProfile]s matching the given query parameters.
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
  Future<List<PatientProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PatientProfile>(
      where: where?.call(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PatientProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PatientProfile.t`.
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
  _ida.Stream<List<PatientProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PatientProfile>(
      where: where?.call(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PatientProfile] matching the given query parameters.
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
  Future<PatientProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PatientProfile>(
      where: where?.call(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PatientProfile] by its [id] or null if no such row exists.
  Future<PatientProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PatientProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PatientProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [PatientProfile]s will have their `id` fields set.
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
  Future<List<PatientProfile>> insert(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PatientProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PatientProfile] and returns the inserted row.
  ///
  /// The returned [PatientProfile] will have its `id` field set.
  Future<PatientProfile> insertRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PatientProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PatientProfile]s in the list and returns the resulting rows.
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
  /// The returned [PatientProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientProfile>> upsert(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    required _is.ColumnSelections<PatientProfileTable> conflictColumns,
    _is.ColumnSelections<PatientProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PatientProfile>(
      rows,
      conflictColumns: conflictColumns(PatientProfile.t),
      updateColumns: updateColumns?.call(PatientProfile.t),
      updateWhere: updateWhere?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PatientProfile] and returns the resulting row.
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
  /// The returned [PatientProfile] will have its `id` field set.
  Future<PatientProfile?> upsertRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    required _is.ColumnSelections<PatientProfileTable> conflictColumns,
    _is.ColumnSelections<PatientProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PatientProfile>(
      row,
      conflictColumns: conflictColumns(PatientProfile.t),
      updateColumns: updateColumns?.call(PatientProfile.t),
      updateWhere: updateWhere?.call(PatientProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [PatientProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientProfile>> update(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    _is.ColumnSelections<PatientProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PatientProfile>(
      rows,
      columns: columns?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PatientProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PatientProfile> updateRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    _is.ColumnSelections<PatientProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PatientProfile>(
      row,
      columns: columns?.call(PatientProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PatientProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PatientProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PatientProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PatientProfile>(
      id,
      columnValues: columnValues(PatientProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PatientProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PatientProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PatientProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PatientProfile>(
      columnValues: columnValues(PatientProfile.t.updateTable),
      where: where(PatientProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PatientProfile]s in the list and returns the deleted rows.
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
  Future<List<PatientProfile>> delete(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PatientProfile>(
      rows,
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PatientProfile].
  Future<PatientProfile> deleteRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PatientProfile>(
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
  Future<List<PatientProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientProfileTable> where,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PatientProfile>(
      where: where(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PatientProfile>(
      where: where?.call(PatientProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PatientProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PatientProfile>(
      where: where(PatientProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
