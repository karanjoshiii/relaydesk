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

abstract class TicketMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isInternal: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isInternal'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ticketId;

  int authorId;

  String authorName;

  String authorRole;

  String body;

  bool isInternal;

  DateTime createdAt;

  /// Returns a shallow copy of this [TicketMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
