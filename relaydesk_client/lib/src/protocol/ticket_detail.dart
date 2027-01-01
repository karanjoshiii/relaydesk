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
import 'package:relaydesk_client/src/protocol/protocol.dart' as _idvqitpb;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'support_queue.dart' as _imzgh198;
import 'support_ticket.dart' as _ijg9ra8u;
import 'ticket_message.dart' as _irbyih9s;

abstract class TicketDetail
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TicketDetail._({
    required this.ticket,
    required this.queue,
    required this.messages,
  });

  factory TicketDetail({
    required _ijg9ra8u.SupportTicket ticket,
    required _imzgh198.SupportQueue queue,
    required List<_irbyih9s.TicketMessage> messages,
  }) = _TicketDetailImpl;

  factory TicketDetail.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketDetail(
      ticket: _idvqitpb.Protocol().deserialize<_ijg9ra8u.SupportTicket>(
        jsonSerialization['ticket'],
      ),
      queue: _idvqitpb.Protocol().deserialize<_imzgh198.SupportQueue>(
        jsonSerialization['queue'],
      ),
      messages: _idvqitpb.Protocol().deserialize<List<_irbyih9s.TicketMessage>>(
        jsonSerialization['messages'],
      ),
    );
  }

  _ijg9ra8u.SupportTicket ticket;

  _imzgh198.SupportQueue queue;

  List<_irbyih9s.TicketMessage> messages;

  /// Returns a shallow copy of this [TicketDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TicketDetail copyWith({
    _ijg9ra8u.SupportTicket? ticket,
    _imzgh198.SupportQueue? queue,
    List<_irbyih9s.TicketMessage>? messages,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketDetail',
      'ticket': ticket.toJson(),
      'queue': queue.toJson(),
      'messages': messages.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketDetail',
      'ticket': ticket.toJsonForProtocol(),
      'queue': queue.toJsonForProtocol(),
      'messages': messages.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TicketDetailImpl extends TicketDetail {
  _TicketDetailImpl({
    required _ijg9ra8u.SupportTicket ticket,
    required _imzgh198.SupportQueue queue,
    required List<_irbyih9s.TicketMessage> messages,
  }) : super._(
         ticket: ticket,
         queue: queue,
         messages: messages,
       );

  /// Returns a shallow copy of this [TicketDetail]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TicketDetail copyWith({
    _ijg9ra8u.SupportTicket? ticket,
    _imzgh198.SupportQueue? queue,
    List<_irbyih9s.TicketMessage>? messages,
  }) {
    return TicketDetail(
      ticket: ticket ?? this.ticket.copyWith(),
      queue: queue ?? this.queue.copyWith(),
      messages: messages ?? this.messages.map((e0) => e0.copyWith()).toList(),
    );
  }
}
