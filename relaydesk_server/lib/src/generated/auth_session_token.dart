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

abstract class AuthSessionToken
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AuthSessionToken._({
    this.id,
    required this.userId,
    required this.token,
    required this.expiresAt,
    required this.createdAt,
  });

  factory AuthSessionToken({
    int? id,
    required int userId,
    required String token,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) = _AuthSessionTokenImpl;

  factory AuthSessionToken.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthSessionToken(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      token: jsonSerialization['token'] as String,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = AuthSessionTokenTable();

  static const db = AuthSessionTokenRepository._();

  @override
  int? id;

  int userId;

  String token;

  DateTime expiresAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AuthSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AuthSessionToken copyWith({
    int? id,
    int? userId,
    String? token,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthSessionToken',
      if (id != null) 'id': id,
      'userId': userId,
      'token': token,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthSessionToken',
      if (id != null) 'id': id,
      'userId': userId,
      'token': token,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static AuthSessionTokenInclude include() {
    return AuthSessionTokenInclude._();
  }

  static AuthSessionTokenIncludeList includeList({
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    AuthSessionTokenInclude? include,
  }) {
    return AuthSessionTokenIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuthSessionTokenImpl extends AuthSessionToken {
  _AuthSessionTokenImpl({
    int? id,
    required int userId,
    required String token,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         token: token,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuthSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AuthSessionToken copyWith({
    Object? id = _Undefined,
    int? userId,
    String? token,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return AuthSessionToken(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      token: token ?? this.token,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class AuthSessionTokenUpdateTable
    extends _is.UpdateTable<AuthSessionTokenTable> {
  AuthSessionTokenUpdateTable(super.table);

  _is.ColumnValue<int, int> userId(int value) => _is.ColumnValue(
    table.userId,
    value,
  );

  _is.ColumnValue<String, String> token(String value) => _is.ColumnValue(
    table.token,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AuthSessionTokenTable extends _is.Table<int?> {
  AuthSessionTokenTable({super.tableRelation})
    : super(tableName: 'auth_session_token') {
    updateTable = AuthSessionTokenUpdateTable(this);
    userId = _is.ColumnInt(
      'userId',
      this,
    );
    token = _is.ColumnString(
      'token',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final AuthSessionTokenUpdateTable updateTable;

  late final _is.ColumnInt userId;

  late final _is.ColumnString token;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    token,
    expiresAt,
    createdAt,
  ];
}

class AuthSessionTokenInclude extends _is.IncludeObject {
  AuthSessionTokenInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AuthSessionToken.t;
}

class AuthSessionTokenIncludeList extends _is.IncludeList {
  AuthSessionTokenIncludeList._({
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AuthSessionToken.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AuthSessionToken.t;
}

class AuthSessionTokenRepository {
  const AuthSessionTokenRepository._();

  /// Returns a list of [AuthSessionToken]s matching the given query parameters.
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
  Future<List<AuthSessionToken>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AuthSessionToken>(
      where: where?.call(AuthSessionToken.t),
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AuthSessionToken]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AuthSessionToken.t`.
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
  _ida.Stream<List<AuthSessionToken>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AuthSessionToken>(
      where: where?.call(AuthSessionToken.t),
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AuthSessionToken] matching the given query parameters.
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
  Future<AuthSessionToken?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? where,
    int? offset,
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AuthSessionToken>(
      where: where?.call(AuthSessionToken.t),
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AuthSessionToken] by its [id] or null if no such row exists.
  Future<AuthSessionToken?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AuthSessionToken>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AuthSessionToken]s in the list and returns the inserted rows.
  ///
  /// The returned [AuthSessionToken]s will have their `id` fields set.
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
  Future<List<AuthSessionToken>> insert(
    _is.DatabaseSession session,
    List<AuthSessionToken> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AuthSessionToken>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AuthSessionToken] and returns the inserted row.
  ///
  /// The returned [AuthSessionToken] will have its `id` field set.
  Future<AuthSessionToken> insertRow(
    _is.DatabaseSession session,
    AuthSessionToken row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AuthSessionToken>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AuthSessionToken]s in the list and returns the resulting rows.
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
  /// The returned [AuthSessionToken]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AuthSessionToken>> upsert(
    _is.DatabaseSession session,
    List<AuthSessionToken> rows, {
    required _is.ColumnSelections<AuthSessionTokenTable> conflictColumns,
    _is.ColumnSelections<AuthSessionTokenTable>? updateColumns,
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AuthSessionToken>(
      rows,
      conflictColumns: conflictColumns(AuthSessionToken.t),
      updateColumns: updateColumns?.call(AuthSessionToken.t),
      updateWhere: updateWhere?.call(AuthSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AuthSessionToken] and returns the resulting row.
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
  /// The returned [AuthSessionToken] will have its `id` field set.
  Future<AuthSessionToken?> upsertRow(
    _is.DatabaseSession session,
    AuthSessionToken row, {
    required _is.ColumnSelections<AuthSessionTokenTable> conflictColumns,
    _is.ColumnSelections<AuthSessionTokenTable>? updateColumns,
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AuthSessionToken>(
      row,
      conflictColumns: conflictColumns(AuthSessionToken.t),
      updateColumns: updateColumns?.call(AuthSessionToken.t),
      updateWhere: updateWhere?.call(AuthSessionToken.t),
      transaction: transaction,
    );
  }

  /// Updates all [AuthSessionToken]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AuthSessionToken>> update(
    _is.DatabaseSession session,
    List<AuthSessionToken> rows, {
    _is.ColumnSelections<AuthSessionTokenTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AuthSessionToken>(
      rows,
      columns: columns?.call(AuthSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AuthSessionToken]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AuthSessionToken> updateRow(
    _is.DatabaseSession session,
    AuthSessionToken row, {
    _is.ColumnSelections<AuthSessionTokenTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AuthSessionToken>(
      row,
      columns: columns?.call(AuthSessionToken.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AuthSessionToken] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AuthSessionToken?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AuthSessionTokenUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AuthSessionToken>(
      id,
      columnValues: columnValues(AuthSessionToken.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AuthSessionToken]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AuthSessionToken>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AuthSessionTokenUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AuthSessionTokenTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AuthSessionToken>(
      columnValues: columnValues(AuthSessionToken.t.updateTable),
      where: where(AuthSessionToken.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AuthSessionToken]s in the list and returns the deleted rows.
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
  Future<List<AuthSessionToken>> delete(
    _is.DatabaseSession session,
    List<AuthSessionToken> rows, {
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AuthSessionToken>(
      rows,
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AuthSessionToken].
  Future<AuthSessionToken> deleteRow(
    _is.DatabaseSession session,
    AuthSessionToken row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AuthSessionToken>(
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
  Future<List<AuthSessionToken>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AuthSessionTokenTable> where,
    _is.OrderByBuilder<AuthSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<AuthSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AuthSessionToken>(
      where: where(AuthSessionToken.t),
      orderBy: orderBy?.call(AuthSessionToken.t),
      orderByList: orderByList?.call(AuthSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AuthSessionTokenTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AuthSessionToken>(
      where: where?.call(AuthSessionToken.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AuthSessionToken] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AuthSessionTokenTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AuthSessionToken>(
      where: where(AuthSessionToken.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
