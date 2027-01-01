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

abstract class QueueOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  QueueOverview._({
    required this.queue,
    required this.openTicketCount,
    required this.breachedSlaCount,
  });

  factory QueueOverview({
    required _imzgh198.SupportQueue queue,
    required int openTicketCount,
    required int breachedSlaCount,
  }) = _QueueOverviewImpl;

  factory QueueOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return QueueOverview(
      queue: _idvqitpb.Protocol().deserialize<_imzgh198.SupportQueue>(
        jsonSerialization['queue'],
      ),
      openTicketCount: jsonSerialization['openTicketCount'] as int,
      breachedSlaCount: jsonSerialization['breachedSlaCount'] as int,
    );
  }

  _imzgh198.SupportQueue queue;

  int openTicketCount;

  int breachedSlaCount;

  /// Returns a shallow copy of this [QueueOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  QueueOverview copyWith({
    _imzgh198.SupportQueue? queue,
    int? openTicketCount,
    int? breachedSlaCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'QueueOverview',
      'queue': queue.toJson(),
      'openTicketCount': openTicketCount,
      'breachedSlaCount': breachedSlaCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'QueueOverview',
      'queue': queue.toJsonForProtocol(),
      'openTicketCount': openTicketCount,
      'breachedSlaCount': breachedSlaCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _QueueOverviewImpl extends QueueOverview {
  _QueueOverviewImpl({
    required _imzgh198.SupportQueue queue,
    required int openTicketCount,
    required int breachedSlaCount,
  }) : super._(
         queue: queue,
         openTicketCount: openTicketCount,
         breachedSlaCount: breachedSlaCount,
       );

  /// Returns a shallow copy of this [QueueOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  QueueOverview copyWith({
    _imzgh198.SupportQueue? queue,
    int? openTicketCount,
    int? breachedSlaCount,
  }) {
    return QueueOverview(
      queue: queue ?? this.queue.copyWith(),
      openTicketCount: openTicketCount ?? this.openTicketCount,
      breachedSlaCount: breachedSlaCount ?? this.breachedSlaCount,
    );
  }
}
