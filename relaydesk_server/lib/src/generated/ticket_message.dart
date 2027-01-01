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

abstract class TicketMessage
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TicketMessage._({
    this.id,
    required this.ticketId,
    required this.authorId,
    required this.authorName,
    required this.authorRole,
    required this.body,
    required this.isInternal,
    required this.createdAt,
  });

  factory TicketMessage({
    int? id,
    required int ticketId,
    required int authorId,
    required String authorName,
    required String authorRole,
    required String body,
    required bool isInternal,
    required DateTime createdAt,
  }) = _TicketMessageImpl;

  factory TicketMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketMessage(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      authorId: jsonSerialization['authorId'] as int,
      authorName: jsonSerialization['authorName'] as String,
      authorRole: jsonSerialization['authorRole'] as String,
      body: jsonSerialization['body'] as String,
      isInternal: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isInternal'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = TicketMessageTable();

  static const db = TicketMessageRepository._();

  @override
  int? id;

  int ticketId;

  int authorId;

  String authorName;

  String authorRole;

  String body;

  bool isInternal;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TicketMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TicketMessage copyWith({
    int? id,
    int? ticketId,
    int? authorId,
    String? authorName,
    String? authorRole,
    String? body,
    bool? isInternal,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketMessage',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'authorId': authorId,
      'authorName': authorName,
      'authorRole': authorRole,
      'body': body,
      'isInternal': isInternal,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketMessage',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      'authorId': authorId,
      'authorName': authorName,
      'authorRole': authorRole,
      'body': body,
      'isInternal': isInternal,
      'createdAt': createdAt.toJson(),
    };
  }

  static TicketMessageInclude include() {
    return TicketMessageInclude._();
  }

  static TicketMessageIncludeList includeList({
    _is.WhereExpressionBuilder<TicketMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    TicketMessageInclude? include,
  }) {
    return TicketMessageIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TicketMessageImpl extends TicketMessage {
  _TicketMessageImpl({
    int? id,
    required int ticketId,
    required int authorId,
    required String authorName,
    required String authorRole,
    required String body,
    required bool isInternal,
    required DateTime createdAt,
  }) : super._(
         id: id,
         ticketId: ticketId,
         authorId: authorId,
         authorName: authorName,
         authorRole: authorRole,
         body: body,
         isInternal: isInternal,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TicketMessage]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TicketMessage copyWith({
    Object? id = _Undefined,
    int? ticketId,
    int? authorId,
    String? authorName,
    String? authorRole,
    String? body,
    bool? isInternal,
    DateTime? createdAt,
  }) {
    return TicketMessage(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      authorId: authorId ?? this.authorId,
      authorName: authorName ?? this.authorName,
      authorRole: authorRole ?? this.authorRole,
      body: body ?? this.body,
      isInternal: isInternal ?? this.isInternal,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TicketMessageUpdateTable extends _is.UpdateTable<TicketMessageTable> {
  TicketMessageUpdateTable(super.table);

  _is.ColumnValue<int, int> ticketId(int value) => _is.ColumnValue(
    table.ticketId,
    value,
  );

  _is.ColumnValue<int, int> authorId(int value) => _is.ColumnValue(
    table.authorId,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<String, String> authorRole(String value) => _is.ColumnValue(
    table.authorRole,
    value,
  );

  _is.ColumnValue<String, String> body(String value) => _is.ColumnValue(
    table.body,
    value,
  );

  _is.ColumnValue<bool, bool> isInternal(bool value) => _is.ColumnValue(
    table.isInternal,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TicketMessageTable extends _is.Table<int?> {
  TicketMessageTable({super.tableRelation})
    : super(tableName: 'ticket_message') {
    updateTable = TicketMessageUpdateTable(this);
    ticketId = _is.ColumnInt(
      'ticketId',
      this,
    );
    authorId = _is.ColumnInt(
      'authorId',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    authorRole = _is.ColumnString(
      'authorRole',
      this,
    );
    body = _is.ColumnString(
      'body',
      this,
    );
    isInternal = _is.ColumnBool(
      'isInternal',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final TicketMessageUpdateTable updateTable;

  late final _is.ColumnInt ticketId;

  late final _is.ColumnInt authorId;

  late final _is.ColumnString authorName;

  late final _is.ColumnString authorRole;

  late final _is.ColumnString body;

  late final _is.ColumnBool isInternal;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    ticketId,
    authorId,
    authorName,
    authorRole,
    body,
    isInternal,
    createdAt,
  ];
}

class TicketMessageInclude extends _is.IncludeObject {
  TicketMessageInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TicketMessage.t;
}

class TicketMessageIncludeList extends _is.IncludeList {
  TicketMessageIncludeList._({
    _is.WhereExpressionBuilder<TicketMessageTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TicketMessage.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TicketMessage.t;
}

class TicketMessageRepository {
  const TicketMessageRepository._();

  /// Returns a list of [TicketMessage]s matching the given query parameters.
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
  Future<List<TicketMessage>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TicketMessage>(
      where: where?.call(TicketMessage.t),
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TicketMessage]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TicketMessage.t`.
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
  _ida.Stream<List<TicketMessage>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketMessageTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TicketMessage>(
      where: where?.call(TicketMessage.t),
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TicketMessage] matching the given query parameters.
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
  Future<TicketMessage?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketMessageTable>? where,
    int? offset,
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TicketMessage>(
      where: where?.call(TicketMessage.t),
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TicketMessage] by its [id] or null if no such row exists.
  Future<TicketMessage?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TicketMessage>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TicketMessage]s in the list and returns the inserted rows.
  ///
  /// The returned [TicketMessage]s will have their `id` fields set.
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
  Future<List<TicketMessage>> insert(
    _is.DatabaseSession session,
    List<TicketMessage> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TicketMessage>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TicketMessage] and returns the inserted row.
  ///
  /// The returned [TicketMessage] will have its `id` field set.
  Future<TicketMessage> insertRow(
    _is.DatabaseSession session,
    TicketMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TicketMessage>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TicketMessage]s in the list and returns the resulting rows.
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
  /// The returned [TicketMessage]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TicketMessage>> upsert(
    _is.DatabaseSession session,
    List<TicketMessage> rows, {
    required _is.ColumnSelections<TicketMessageTable> conflictColumns,
    _is.ColumnSelections<TicketMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<TicketMessageTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TicketMessage>(
      rows,
      conflictColumns: conflictColumns(TicketMessage.t),
      updateColumns: updateColumns?.call(TicketMessage.t),
      updateWhere: updateWhere?.call(TicketMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TicketMessage] and returns the resulting row.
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
  /// The returned [TicketMessage] will have its `id` field set.
  Future<TicketMessage?> upsertRow(
    _is.DatabaseSession session,
    TicketMessage row, {
    required _is.ColumnSelections<TicketMessageTable> conflictColumns,
    _is.ColumnSelections<TicketMessageTable>? updateColumns,
    _is.WhereExpressionBuilder<TicketMessageTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TicketMessage>(
      row,
      conflictColumns: conflictColumns(TicketMessage.t),
      updateColumns: updateColumns?.call(TicketMessage.t),
      updateWhere: updateWhere?.call(TicketMessage.t),
      transaction: transaction,
    );
  }

  /// Updates all [TicketMessage]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TicketMessage>> update(
    _is.DatabaseSession session,
    List<TicketMessage> rows, {
    _is.ColumnSelections<TicketMessageTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TicketMessage>(
      rows,
      columns: columns?.call(TicketMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TicketMessage]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TicketMessage> updateRow(
    _is.DatabaseSession session,
    TicketMessage row, {
    _is.ColumnSelections<TicketMessageTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TicketMessage>(
      row,
      columns: columns?.call(TicketMessage.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TicketMessage] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TicketMessage?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TicketMessageUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TicketMessage>(
      id,
      columnValues: columnValues(TicketMessage.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TicketMessage]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TicketMessage>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TicketMessageUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<TicketMessageTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TicketMessage>(
      columnValues: columnValues(TicketMessage.t.updateTable),
      where: where(TicketMessage.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TicketMessage]s in the list and returns the deleted rows.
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
  Future<List<TicketMessage>> delete(
    _is.DatabaseSession session,
    List<TicketMessage> rows, {
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TicketMessage>(
      rows,
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TicketMessage].
  Future<TicketMessage> deleteRow(
    _is.DatabaseSession session,
    TicketMessage row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TicketMessage>(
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
  Future<List<TicketMessage>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TicketMessageTable> where,
    _is.OrderByBuilder<TicketMessageTable>? orderBy,
    _is.OrderByListBuilder<TicketMessageTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TicketMessage>(
      where: where(TicketMessage.t),
      orderBy: orderBy?.call(TicketMessage.t),
      orderByList: orderByList?.call(TicketMessage.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TicketMessageTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TicketMessage>(
      where: where?.call(TicketMessage.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TicketMessage] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TicketMessageTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TicketMessage>(
      where: where(TicketMessage.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
