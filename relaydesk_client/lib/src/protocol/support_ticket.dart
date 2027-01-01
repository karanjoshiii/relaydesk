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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'ticket_priority.dart' as _ir8sepa9;
import 'ticket_status.dart' as _i6gr5kxf;

abstract class SupportTicket
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['firstResponseAt'],
            ),
      slaDueAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['slaDueAt'],
      ),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['resolvedAt'],
            ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [SupportTicket]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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
    DateTime? firstResponseAt = const _isc.$UndefinedDateTime(),
    DateTime? slaDueAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
    DateTime? firstResponseAt = const _isc.$UndefinedDateTime(),
    DateTime? slaDueAt,
    DateTime? resolvedAt = const _isc.$UndefinedDateTime(),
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
      firstResponseAt: firstResponseAt is _isc.UndefinedSentinel
          ? this.firstResponseAt
          : firstResponseAt,
      slaDueAt: slaDueAt ?? this.slaDueAt,
      resolvedAt: resolvedAt is _isc.UndefinedSentinel
          ? this.resolvedAt
          : resolvedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
