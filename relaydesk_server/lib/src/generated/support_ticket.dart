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
import 'ticket_priority.dart' as _ir8sepa9;
import 'ticket_status.dart' as _i6gr5kxf;

abstract class SupportTicket
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  SupportTicket._({
    this.id,
    required this.code,
    required this.subject,
    required this.description,
    required this.priority,
    required this.status,
    required this.queueId,
    required this.customerId,
    required this.customerName,
    this.assignedAgentId,
    this.assignedAgentName,
    required this.tags,
    this.firstResponseAt,
    required this.slaDueAt,
    this.resolvedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SupportTicket({
    int? id,
    required String code,
    required String subject,
    required String description,
    required _ir8sepa9.TicketPriority priority,
    required _i6gr5kxf.TicketStatus status,
    required int queueId,
    required int customerId,
    required String customerName,
    int? assignedAgentId,
    String? assignedAgentName,
    required String tags,
    DateTime? firstResponseAt,
    required DateTime slaDueAt,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SupportTicketImpl;

  factory SupportTicket.fromJson(Map<String, dynamic> jsonSerialization) {
    return SupportTicket(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      subject: jsonSerialization['subject'] as String,
      description: jsonSerialization['description'] as String,
      priority: _ir8sepa9.TicketPriority.fromJson(
        (jsonSerialization['priority'] as String),
      ),
      status: _i6gr5kxf.TicketStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      queueId: jsonSerialization['queueId'] as int,
      customerId: jsonSerialization['customerId'] as int,
      customerName: jsonSerialization['customerName'] as String,
      assignedAgentId: jsonSerialization['assignedAgentId'] as int?,
      assignedAgentName: jsonSerialization['assignedAgentName'] as String?,
      tags: jsonSerialization['tags'] as String,
      firstResponseAt: jsonSerialization['firstResponseAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['firstResponseAt'],
            ),
      slaDueAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['slaDueAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = SupportTicketTable();

  static const db = SupportTicketRepository._();

  @override
  int? id;

  String code;

  String subject;

  String description;

  _ir8sepa9.TicketPriority priority;

  _i6gr5kxf.TicketStatus status;

  int queueId;

  int customerId;

  String customerName;

  int? assignedAgentId;

  String? assignedAgentName;

  String tags;

  DateTime? firstResponseAt;

  DateTime slaDueAt;

  DateTime? resolvedAt;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [SupportTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  SupportTicket copyWith({
    int? id,
    String? code,
    String? subject,
    String? description,
    _ir8sepa9.TicketPriority? priority,
    _i6gr5kxf.TicketStatus? status,
    int? queueId,
    int? customerId,
    String? customerName,
    int? assignedAgentId,
    String? assignedAgentName,
    String? tags,
    DateTime? firstResponseAt = const _is.$UndefinedDateTime(),
    DateTime? slaDueAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SupportTicket',
      if (id != null) 'id': id,
      'code': code,
      'subject': subject,
      'description': description,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'queueId': queueId,
      'customerId': customerId,
      'customerName': customerName,
      if (assignedAgentId != null) 'assignedAgentId': assignedAgentId,
      if (assignedAgentName != null) 'assignedAgentName': assignedAgentName,
      'tags': tags,
      if (firstResponseAt != null) 'firstResponseAt': firstResponseAt?.toJson(),
      'slaDueAt': slaDueAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SupportTicket',
      if (id != null) 'id': id,
      'code': code,
      'subject': subject,
      'description': description,
      'priority': priority.toJson(),
      'status': status.toJson(),
      'queueId': queueId,
      'customerId': customerId,
      'customerName': customerName,
      if (assignedAgentId != null) 'assignedAgentId': assignedAgentId,
      if (assignedAgentName != null) 'assignedAgentName': assignedAgentName,
      'tags': tags,
      if (firstResponseAt != null) 'firstResponseAt': firstResponseAt?.toJson(),
      'slaDueAt': slaDueAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static SupportTicketInclude include() {
    return SupportTicketInclude._();
  }

  static SupportTicketIncludeList includeList({
    _is.WhereExpressionBuilder<SupportTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    SupportTicketInclude? include,
  }) {
    return SupportTicketIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SupportTicketImpl extends SupportTicket {
  _SupportTicketImpl({
    int? id,
    required String code,
    required String subject,
    required String description,
    required _ir8sepa9.TicketPriority priority,
    required _i6gr5kxf.TicketStatus status,
    required int queueId,
    required int customerId,
    required String customerName,
    int? assignedAgentId,
    String? assignedAgentName,
    required String tags,
    DateTime? firstResponseAt,
    required DateTime slaDueAt,
    DateTime? resolvedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         code: code,
         subject: subject,
         description: description,
         priority: priority,
         status: status,
         queueId: queueId,
         customerId: customerId,
         customerName: customerName,
         assignedAgentId: assignedAgentId,
         assignedAgentName: assignedAgentName,
         tags: tags,
         firstResponseAt: firstResponseAt,
         slaDueAt: slaDueAt,
         resolvedAt: resolvedAt,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [SupportTicket]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  SupportTicket copyWith({
    Object? id = _Undefined,
    String? code,
    String? subject,
    String? description,
    _ir8sepa9.TicketPriority? priority,
    _i6gr5kxf.TicketStatus? status,
    int? queueId,
    int? customerId,
    String? customerName,
    Object? assignedAgentId = _Undefined,
    Object? assignedAgentName = _Undefined,
    String? tags,
    DateTime? firstResponseAt = const _is.$UndefinedDateTime(),
    DateTime? slaDueAt,
    DateTime? resolvedAt = const _is.$UndefinedDateTime(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SupportTicket(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      subject: subject ?? this.subject,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      queueId: queueId ?? this.queueId,
      customerId: customerId ?? this.customerId,
      customerName: customerName ?? this.customerName,
      assignedAgentId: assignedAgentId is int?
          ? assignedAgentId
          : this.assignedAgentId,
      assignedAgentName: assignedAgentName is String?
          ? assignedAgentName
          : this.assignedAgentName,
      tags: tags ?? this.tags,
      firstResponseAt: firstResponseAt is _is.UndefinedSentinel
          ? this.firstResponseAt
          : firstResponseAt,
      slaDueAt: slaDueAt ?? this.slaDueAt,
      resolvedAt: resolvedAt is _is.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class SupportTicketUpdateTable extends _is.UpdateTable<SupportTicketTable> {
  SupportTicketUpdateTable(super.table);

  _is.ColumnValue<String, String> code(String value) => _is.ColumnValue(
    table.code,
    value,
  );

  _is.ColumnValue<String, String> subject(String value) => _is.ColumnValue(
    table.subject,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<_ir8sepa9.TicketPriority, _ir8sepa9.TicketPriority> priority(
    _ir8sepa9.TicketPriority value,
  ) => _is.ColumnValue(
    table.priority,
    value,
  );

  _is.ColumnValue<_i6gr5kxf.TicketStatus, _i6gr5kxf.TicketStatus> status(
    _i6gr5kxf.TicketStatus value,
  ) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> queueId(int value) => _is.ColumnValue(
    table.queueId,
    value,
  );

  _is.ColumnValue<int, int> customerId(int value) => _is.ColumnValue(
    table.customerId,
    value,
  );

  _is.ColumnValue<String, String> customerName(String value) => _is.ColumnValue(
    table.customerName,
    value,
  );

  _is.ColumnValue<int, int> assignedAgentId(int? value) => _is.ColumnValue(
    table.assignedAgentId,
    value,
  );

  _is.ColumnValue<String, String> assignedAgentName(String? value) =>
      _is.ColumnValue(
        table.assignedAgentName,
        value,
      );

  _is.ColumnValue<String, String> tags(String value) => _is.ColumnValue(
    table.tags,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> firstResponseAt(DateTime? value) =>
      _is.ColumnValue(
        table.firstResponseAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> slaDueAt(DateTime value) =>
      _is.ColumnValue(
        table.slaDueAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _is.ColumnValue(
        table.resolvedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class SupportTicketTable extends _is.Table<int?> {
  SupportTicketTable({super.tableRelation})
    : super(tableName: 'support_ticket') {
    updateTable = SupportTicketUpdateTable(this);
    code = _is.ColumnString(
      'code',
      this,
    );
    subject = _is.ColumnString(
      'subject',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    priority = _is.ColumnEnum(
      'priority',
      this,
      _is.EnumSerialization.byName,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
    );
    queueId = _is.ColumnInt(
      'queueId',
      this,
    );
    customerId = _is.ColumnInt(
      'customerId',
      this,
    );
    customerName = _is.ColumnString(
      'customerName',
      this,
    );
    assignedAgentId = _is.ColumnInt(
      'assignedAgentId',
      this,
    );
    assignedAgentName = _is.ColumnString(
      'assignedAgentName',
      this,
    );
    tags = _is.ColumnString(
      'tags',
      this,
    );
    firstResponseAt = _is.ColumnDateTime(
      'firstResponseAt',
      this,
    );
    slaDueAt = _is.ColumnDateTime(
      'slaDueAt',
      this,
    );
    resolvedAt = _is.ColumnDateTime(
      'resolvedAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final SupportTicketUpdateTable updateTable;

  late final _is.ColumnString code;

  late final _is.ColumnString subject;

  late final _is.ColumnString description;

  late final _is.ColumnEnum<_ir8sepa9.TicketPriority> priority;

  late final _is.ColumnEnum<_i6gr5kxf.TicketStatus> status;

  late final _is.ColumnInt queueId;

  late final _is.ColumnInt customerId;

  late final _is.ColumnString customerName;

  late final _is.ColumnInt assignedAgentId;

  late final _is.ColumnString assignedAgentName;

  late final _is.ColumnString tags;

  late final _is.ColumnDateTime firstResponseAt;

  late final _is.ColumnDateTime slaDueAt;

  late final _is.ColumnDateTime resolvedAt;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    code,
    subject,
    description,
    priority,
    status,
    queueId,
    customerId,
    customerName,
    assignedAgentId,
    assignedAgentName,
    tags,
    firstResponseAt,
    slaDueAt,
    resolvedAt,
    createdAt,
    updatedAt,
  ];
}

class SupportTicketInclude extends _is.IncludeObject {
  SupportTicketInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => SupportTicket.t;
}

class SupportTicketIncludeList extends _is.IncludeList {
  SupportTicketIncludeList._({
    _is.WhereExpressionBuilder<SupportTicketTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(SupportTicket.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => SupportTicket.t;
}

class SupportTicketRepository {
  const SupportTicketRepository._();

  /// Returns a list of [SupportTicket]s matching the given query parameters.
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
  Future<List<SupportTicket>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<SupportTicket>(
      where: where?.call(SupportTicket.t),
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [SupportTicket]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `SupportTicket.t`.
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
  _ida.Stream<List<SupportTicket>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportTicketTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<SupportTicket>(
      where: where?.call(SupportTicket.t),
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [SupportTicket] matching the given query parameters.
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
  Future<SupportTicket?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportTicketTable>? where,
    int? offset,
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<SupportTicket>(
      where: where?.call(SupportTicket.t),
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [SupportTicket] by its [id] or null if no such row exists.
  Future<SupportTicket?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<SupportTicket>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [SupportTicket]s in the list and returns the inserted rows.
  ///
  /// The returned [SupportTicket]s will have their `id` fields set.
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
  Future<List<SupportTicket>> insert(
    _is.DatabaseSession session,
    List<SupportTicket> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<SupportTicket>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [SupportTicket] and returns the inserted row.
  ///
  /// The returned [SupportTicket] will have its `id` field set.
  Future<SupportTicket> insertRow(
    _is.DatabaseSession session,
    SupportTicket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<SupportTicket>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [SupportTicket]s in the list and returns the resulting rows.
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
  /// The returned [SupportTicket]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SupportTicket>> upsert(
    _is.DatabaseSession session,
    List<SupportTicket> rows, {
    required _is.ColumnSelections<SupportTicketTable> conflictColumns,
    _is.ColumnSelections<SupportTicketTable>? updateColumns,
    _is.WhereExpressionBuilder<SupportTicketTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<SupportTicket>(
      rows,
      conflictColumns: conflictColumns(SupportTicket.t),
      updateColumns: updateColumns?.call(SupportTicket.t),
      updateWhere: updateWhere?.call(SupportTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [SupportTicket] and returns the resulting row.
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
  /// The returned [SupportTicket] will have its `id` field set.
  Future<SupportTicket?> upsertRow(
    _is.DatabaseSession session,
    SupportTicket row, {
    required _is.ColumnSelections<SupportTicketTable> conflictColumns,
    _is.ColumnSelections<SupportTicketTable>? updateColumns,
    _is.WhereExpressionBuilder<SupportTicketTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<SupportTicket>(
      row,
      conflictColumns: conflictColumns(SupportTicket.t),
      updateColumns: updateColumns?.call(SupportTicket.t),
      updateWhere: updateWhere?.call(SupportTicket.t),
      transaction: transaction,
    );
  }

  /// Updates all [SupportTicket]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SupportTicket>> update(
    _is.DatabaseSession session,
    List<SupportTicket> rows, {
    _is.ColumnSelections<SupportTicketTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<SupportTicket>(
      rows,
      columns: columns?.call(SupportTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [SupportTicket]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<SupportTicket> updateRow(
    _is.DatabaseSession session,
    SupportTicket row, {
    _is.ColumnSelections<SupportTicketTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<SupportTicket>(
      row,
      columns: columns?.call(SupportTicket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [SupportTicket] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<SupportTicket?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SupportTicketUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<SupportTicket>(
      id,
      columnValues: columnValues(SupportTicket.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [SupportTicket]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<SupportTicket>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SupportTicketUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SupportTicketTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<SupportTicket>(
      columnValues: columnValues(SupportTicket.t.updateTable),
      where: where(SupportTicket.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [SupportTicket]s in the list and returns the deleted rows.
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
  Future<List<SupportTicket>> delete(
    _is.DatabaseSession session,
    List<SupportTicket> rows, {
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<SupportTicket>(
      rows,
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [SupportTicket].
  Future<SupportTicket> deleteRow(
    _is.DatabaseSession session,
    SupportTicket row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<SupportTicket>(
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
  Future<List<SupportTicket>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SupportTicketTable> where,
    _is.OrderByBuilder<SupportTicketTable>? orderBy,
    _is.OrderByListBuilder<SupportTicketTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<SupportTicket>(
      where: where(SupportTicket.t),
      orderBy: orderBy?.call(SupportTicket.t),
      orderByList: orderByList?.call(SupportTicket.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SupportTicketTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<SupportTicket>(
      where: where?.call(SupportTicket.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [SupportTicket] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SupportTicketTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<SupportTicket>(
      where: where(SupportTicket.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
