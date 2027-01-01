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

abstract class DeskStreamUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeskStreamUpdate._({
    required this.kind,
    this.ticketId,
    this.queueId,
    required this.message,
    required this.timestamp,
  });

  factory DeskStreamUpdate({
    required String kind,
    int? ticketId,
    int? queueId,
    required String message,
    required DateTime timestamp,
  }) = _DeskStreamUpdateImpl;

  factory DeskStreamUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeskStreamUpdate(
      kind: jsonSerialization['kind'] as String,
      ticketId: jsonSerialization['ticketId'] as int?,
      queueId: jsonSerialization['queueId'] as int?,
      message: jsonSerialization['message'] as String,
      timestamp: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['timestamp'],
      ),
    );
  }

  String kind;

  int? ticketId;

  int? queueId;

  String message;

  DateTime timestamp;

  /// Returns a shallow copy of this [DeskStreamUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeskStreamUpdate copyWith({
    String? kind,
    int? ticketId,
    int? queueId,
    String? message,
    DateTime? timestamp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeskStreamUpdate',
      'kind': kind,
      if (ticketId != null) 'ticketId': ticketId,
      if (queueId != null) 'queueId': queueId,
      'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeskStreamUpdate',
      'kind': kind,
      if (ticketId != null) 'ticketId': ticketId,
      if (queueId != null) 'queueId': queueId,
      'message': message,
      'timestamp': timestamp.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DeskStreamUpdateImpl extends DeskStreamUpdate {
  _DeskStreamUpdateImpl({
    required String kind,
    int? ticketId,
    int? queueId,
    required String message,
    required DateTime timestamp,
  }) : super._(
         kind: kind,
         ticketId: ticketId,
         queueId: queueId,
         message: message,
         timestamp: timestamp,
       );

  /// Returns a shallow copy of this [DeskStreamUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeskStreamUpdate copyWith({
    String? kind,
    Object? ticketId = _Undefined,
    Object? queueId = _Undefined,
    String? message,
    DateTime? timestamp,
  }) {
    return DeskStreamUpdate(
      kind: kind ?? this.kind,
      ticketId: ticketId is int? ? ticketId : this.ticketId,
      queueId: queueId is int? ? queueId : this.queueId,
      message: message ?? this.message,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}
