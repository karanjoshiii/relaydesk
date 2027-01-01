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

abstract class CannedReply
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CannedReply._({
    this.id,
    required this.title,
    required this.category,
    required this.body,
    required this.authorName,
    required this.usageCount,
    required this.updatedAt,
  });

  factory CannedReply({
    int? id,
    required String title,
    required String category,
    required String body,
    required String authorName,
    required int usageCount,
    required DateTime updatedAt,
  }) = _CannedReplyImpl;

  factory CannedReply.fromJson(Map<String, dynamic> jsonSerialization) {
    return CannedReply(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      category: jsonSerialization['category'] as String,
      body: jsonSerialization['body'] as String,
      authorName: jsonSerialization['authorName'] as String,
      usageCount: jsonSerialization['usageCount'] as int,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CannedReplyTable();

  static const db = CannedReplyRepository._();

  @override
  int? id;

  String title;

  String category;

  String body;

  String authorName;

  int usageCount;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CannedReply]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CannedReply copyWith({
    int? id,
    String? title,
    String? category,
    String? body,
    String? authorName,
    int? usageCount,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CannedReply',
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'body': body,
      'authorName': authorName,
      'usageCount': usageCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CannedReply',
      if (id != null) 'id': id,
      'title': title,
      'category': category,
      'body': body,
      'authorName': authorName,
      'usageCount': usageCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CannedReplyInclude include() {
    return CannedReplyInclude._();
  }

  static CannedReplyIncludeList includeList({
    _is.WhereExpressionBuilder<CannedReplyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    CannedReplyInclude? include,
  }) {
    return CannedReplyIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CannedReplyImpl extends CannedReply {
  _CannedReplyImpl({
    int? id,
    required String title,
    required String category,
    required String body,
    required String authorName,
    required int usageCount,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         title: title,
         category: category,
         body: body,
         authorName: authorName,
         usageCount: usageCount,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CannedReply]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CannedReply copyWith({
    Object? id = _Undefined,
    String? title,
    String? category,
    String? body,
    String? authorName,
    int? usageCount,
    DateTime? updatedAt,
  }) {
    return CannedReply(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      body: body ?? this.body,
      authorName: authorName ?? this.authorName,
      usageCount: usageCount ?? this.usageCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CannedReplyUpdateTable extends _is.UpdateTable<CannedReplyTable> {
  CannedReplyUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> category(String value) => _is.ColumnValue(
    table.category,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<int, int> usageCount(int value) => _is.ColumnValue(
    table.usageCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CannedReplyTable extends _is.Table<int?> {
  CannedReplyTable({super.tableRelation}) : super(tableName: 'canned_reply') {
    updateTable = CannedReplyUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    category = _is.ColumnString(
      'category',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    usageCount = _is.ColumnInt(
      'usageCount',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CannedReplyUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString category;

  late final _is.ColumnString body;

  late final _is.ColumnString authorName;

  late final _is.ColumnInt usageCount;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    category,
    body,
    authorName,
    usageCount,
    updatedAt,
  ];
}

class CannedReplyInclude extends _is.IncludeObject {
  CannedReplyInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CannedReply.t;
}

class CannedReplyIncludeList extends _is.IncludeList {
  CannedReplyIncludeList._({
    _is.WhereExpressionBuilder<CannedReplyTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CannedReply.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CannedReply.t;
}

class CannedReplyRepository {
  const CannedReplyRepository._();

  /// Returns a list of [CannedReply]s matching the given query parameters.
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
  Future<List<CannedReply>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CannedReplyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CannedReply>(
      where: where?.call(CannedReply.t),
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CannedReply]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CannedReply.t`.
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
  _ida.Stream<List<CannedReply>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CannedReplyTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CannedReply>(
      where: where?.call(CannedReply.t),
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CannedReply] matching the given query parameters.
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
  Future<CannedReply?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CannedReplyTable>? where,
    int? offset,
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CannedReply>(
      where: where?.call(CannedReply.t),
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CannedReply] by its [id] or null if no such row exists.
  Future<CannedReply?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CannedReply>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CannedReply]s in the list and returns the inserted rows.
  ///
  /// The returned [CannedReply]s will have their `id` fields set.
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
  Future<List<CannedReply>> insert(
    _is.DatabaseSession session,
    List<CannedReply> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CannedReply>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CannedReply] and returns the inserted row.
  ///
  /// The returned [CannedReply] will have its `id` field set.
  Future<CannedReply> insertRow(
    _is.DatabaseSession session,
    CannedReply row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CannedReply>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CannedReply]s in the list and returns the resulting rows.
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
  /// The returned [CannedReply]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CannedReply>> upsert(
    _is.DatabaseSession session,
    List<CannedReply> rows, {
    required _is.ColumnSelections<CannedReplyTable> conflictColumns,
    _is.ColumnSelections<CannedReplyTable>? updateColumns,
    _is.WhereExpressionBuilder<CannedReplyTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CannedReply>(
      rows,
      conflictColumns: conflictColumns(CannedReply.t),
      updateColumns: updateColumns?.call(CannedReply.t),
      updateWhere: updateWhere?.call(CannedReply.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CannedReply] and returns the resulting row.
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
  /// The returned [CannedReply] will have its `id` field set.
  Future<CannedReply?> upsertRow(
    _is.DatabaseSession session,
    CannedReply row, {
    required _is.ColumnSelections<CannedReplyTable> conflictColumns,
    _is.ColumnSelections<CannedReplyTable>? updateColumns,
    _is.WhereExpressionBuilder<CannedReplyTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CannedReply>(
      row,
      conflictColumns: conflictColumns(CannedReply.t),
      updateColumns: updateColumns?.call(CannedReply.t),
      updateWhere: updateWhere?.call(CannedReply.t),
      transaction: transaction,
    );
  }

  /// Updates all [CannedReply]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CannedReply>> update(
    _is.DatabaseSession session,
    List<CannedReply> rows, {
    _is.ColumnSelections<CannedReplyTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CannedReply>(
      rows,
      columns: columns?.call(CannedReply.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CannedReply]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CannedReply> updateRow(
    _is.DatabaseSession session,
    CannedReply row, {
    _is.ColumnSelections<CannedReplyTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CannedReply>(
      row,
      columns: columns?.call(CannedReply.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CannedReply] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CannedReply?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CannedReplyUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CannedReply>(
      id,
      columnValues: columnValues(CannedReply.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CannedReply]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CannedReply>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CannedReplyUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CannedReplyTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CannedReply>(
      columnValues: columnValues(CannedReply.t.updateTable),
      where: where(CannedReply.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CannedReply]s in the list and returns the deleted rows.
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
  Future<List<CannedReply>> delete(
    _is.DatabaseSession session,
    List<CannedReply> rows, {
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CannedReply>(
      rows,
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CannedReply].
  Future<CannedReply> deleteRow(
    _is.DatabaseSession session,
    CannedReply row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CannedReply>(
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
  Future<List<CannedReply>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CannedReplyTable> where,
    _is.OrderByBuilder<CannedReplyTable>? orderBy,
    _is.OrderByListBuilder<CannedReplyTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CannedReply>(
      where: where(CannedReply.t),
      orderBy: orderBy?.call(CannedReply.t),
      orderByList: orderByList?.call(CannedReply.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CannedReplyTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CannedReply>(
      where: where?.call(CannedReply.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CannedReply] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CannedReplyTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CannedReply>(
      where: where(CannedReply.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
