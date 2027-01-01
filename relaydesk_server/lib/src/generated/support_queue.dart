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

abstract class SupportQueue
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SupportQueue._({
    this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.slaFirstResponseMinutes,
    required this.slaResolutionMinutes,
    required this.createdAt,
  });

  factory SupportQueue({
    int? id,
    required String name,
    required String slug,
    required String description,
    required int slaFirstResponseMinutes,
    required int slaResolutionMinutes,
    required DateTime createdAt,
  }) = _SupportQueueImpl;

  factory SupportQueue.fromJson(Map<String, dynamic> jsonSerialization) {
    return SupportQueue(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      slug: jsonSerialization['slug'] as String,
      description: jsonSerialization['description'] as String,
      slaFirstResponseMinutes:
          jsonSerialization['slaFirstResponseMinutes'] as int,
      slaResolutionMinutes: jsonSerialization['slaResolutionMinutes'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = SupportQueueTable();

  static const db = SupportQueueRepository._();

  @override
  int? id;

  String name;

  String slug;

  String description;

  int slaFirstResponseMinutes;

  int slaResolutionMinutes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SupportQueue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SupportQueue copyWith({
    int? id,
    String? name,
    String? slug,
    String? description,
    int? slaFirstResponseMinutes,
    int? slaResolutionMinutes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportQueue',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'slaFirstResponseMinutes': slaFirstResponseMinutes,
      'slaResolutionMinutes': slaResolutionMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SupportQueue',
      if (id != null) 'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'slaFirstResponseMinutes': slaFirstResponseMinutes,
      'slaResolutionMinutes': slaResolutionMinutes,
      'createdAt': createdAt.toJson(),
    };
  }

  static SupportQueueInclude include() {
    return SupportQueueInclude._();
  }

  static SupportQueueIncludeList includeList({
    _is.WhereExpressionBuilder<SupportQueueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    SupportQueueInclude? include,
  }) {
    return SupportQueueIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SupportQueueImpl extends SupportQueue {
  _SupportQueueImpl({
    int? id,
    required String name,
    required String slug,
    required String description,
    required int slaFirstResponseMinutes,
    required int slaResolutionMinutes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         name: name,
         slug: slug,
         description: description,
         slaFirstResponseMinutes: slaFirstResponseMinutes,
         slaResolutionMinutes: slaResolutionMinutes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [SupportQueue]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SupportQueue copyWith({
    Object? id = _Undefined,
    String? name,
    String? slug,
    String? description,
    int? slaFirstResponseMinutes,
    int? slaResolutionMinutes,
    DateTime? createdAt,
  }) {
    return SupportQueue(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      slaFirstResponseMinutes:
          slaFirstResponseMinutes ?? this.slaFirstResponseMinutes,
      slaResolutionMinutes: slaResolutionMinutes ?? this.slaResolutionMinutes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class SupportQueueUpdateTable extends _is.UpdateTable<SupportQueueTable> {
  SupportQueueUpdateTable(super.table);

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<int, int> slaFirstResponseMinutes(int value) =>
      _is.ColumnValue(
        table.slaFirstResponseMinutes,
        value,
      );

  _is.ColumnValue<int, int> slaResolutionMinutes(int value) => _is.ColumnValue(
    table.slaResolutionMinutes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class SupportQueueTable extends _is.Table<int?> {
  SupportQueueTable({super.tableRelation}) : super(tableName: 'support_queue') {
    updateTable = SupportQueueUpdateTable(this);
    name = _is.ColumnString(
      'name',
      this,
    );
    slug = _is.ColumnString(
      'slug',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    slaFirstResponseMinutes = _is.ColumnInt(
      'slaFirstResponseMinutes',
      this,
    );
    slaResolutionMinutes = _is.ColumnInt(
      'slaResolutionMinutes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final SupportQueueUpdateTable updateTable;

  late final _is.ColumnString name;

  late final _is.ColumnString slug;

  late final _is.ColumnString description;

  late final _is.ColumnInt slaFirstResponseMinutes;

  late final _is.ColumnInt slaResolutionMinutes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    name,
    slug,
    description,
    slaFirstResponseMinutes,
    slaResolutionMinutes,
    createdAt,
  ];
}

class SupportQueueInclude extends _is.IncludeObject {
  SupportQueueInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SupportQueue.t;
}

class SupportQueueIncludeList extends _is.IncludeList {
  SupportQueueIncludeList._({
    _is.WhereExpressionBuilder<SupportQueueTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SupportQueue.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SupportQueue.t;
}

class SupportQueueRepository {
  const SupportQueueRepository._();

  /// Returns a list of [SupportQueue]s matching the given query parameters.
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
  Future<List<SupportQueue>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportQueueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SupportQueue>(
      where: where?.call(SupportQueue.t),
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SupportQueue]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SupportQueue.t`.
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
  _ida.Stream<List<SupportQueue>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportQueueTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SupportQueue>(
      where: where?.call(SupportQueue.t),
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SupportQueue] matching the given query parameters.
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
  Future<SupportQueue?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportQueueTable>? where,
    int? offset,
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SupportQueue>(
      where: where?.call(SupportQueue.t),
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SupportQueue] by its [id] or null if no such row exists.
  Future<SupportQueue?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SupportQueue>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SupportQueue]s in the list and returns the inserted rows.
  ///
  /// The returned [SupportQueue]s will have their `id` fields set.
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
  Future<List<SupportQueue>> insert(
    _is.DatabaseSession session,
    List<SupportQueue> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SupportQueue>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SupportQueue] and returns the inserted row.
  ///
  /// The returned [SupportQueue] will have its `id` field set.
  Future<SupportQueue> insertRow(
    _is.DatabaseSession session,
    SupportQueue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SupportQueue>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SupportQueue]s in the list and returns the resulting rows.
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
  /// The returned [SupportQueue]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SupportQueue>> upsert(
    _is.DatabaseSession session,
    List<SupportQueue> rows, {
    required _is.ColumnSelections<SupportQueueTable> conflictColumns,
    _is.ColumnSelections<SupportQueueTable>? updateColumns,
    _is.WhereExpressionBuilder<SupportQueueTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SupportQueue>(
      rows,
      conflictColumns: conflictColumns(SupportQueue.t),
      updateColumns: updateColumns?.call(SupportQueue.t),
      updateWhere: updateWhere?.call(SupportQueue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SupportQueue] and returns the resulting row.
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
  /// The returned [SupportQueue] will have its `id` field set.
  Future<SupportQueue?> upsertRow(
    _is.DatabaseSession session,
    SupportQueue row, {
    required _is.ColumnSelections<SupportQueueTable> conflictColumns,
    _is.ColumnSelections<SupportQueueTable>? updateColumns,
    _is.WhereExpressionBuilder<SupportQueueTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SupportQueue>(
      row,
      conflictColumns: conflictColumns(SupportQueue.t),
      updateColumns: updateColumns?.call(SupportQueue.t),
      updateWhere: updateWhere?.call(SupportQueue.t),
      transaction: transaction,
    );
  }

  /// Updates all [SupportQueue]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SupportQueue>> update(
    _is.DatabaseSession session,
    List<SupportQueue> rows, {
    _is.ColumnSelections<SupportQueueTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SupportQueue>(
      rows,
      columns: columns?.call(SupportQueue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SupportQueue]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SupportQueue> updateRow(
    _is.DatabaseSession session,
    SupportQueue row, {
    _is.ColumnSelections<SupportQueueTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SupportQueue>(
      row,
      columns: columns?.call(SupportQueue.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SupportQueue] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SupportQueue?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SupportQueueUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SupportQueue>(
      id,
      columnValues: columnValues(SupportQueue.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SupportQueue]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SupportQueue>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SupportQueueUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SupportQueueTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SupportQueue>(
      columnValues: columnValues(SupportQueue.t.updateTable),
      where: where(SupportQueue.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SupportQueue]s in the list and returns the deleted rows.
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
  Future<List<SupportQueue>> delete(
    _is.DatabaseSession session,
    List<SupportQueue> rows, {
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SupportQueue>(
      rows,
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SupportQueue].
  Future<SupportQueue> deleteRow(
    _is.DatabaseSession session,
    SupportQueue row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SupportQueue>(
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
  Future<List<SupportQueue>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SupportQueueTable> where,
    _is.OrderByBuilder<SupportQueueTable>? orderBy,
    _is.OrderByListBuilder<SupportQueueTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SupportQueue>(
      where: where(SupportQueue.t),
      orderBy: orderBy?.call(SupportQueue.t),
      orderByList: orderByList?.call(SupportQueue.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportQueueTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SupportQueue>(
      where: where?.call(SupportQueue.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SupportQueue] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SupportQueueTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SupportQueue>(
      where: where(SupportQueue.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
