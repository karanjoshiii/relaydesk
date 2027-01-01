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
import 'ticket_message.dart' as _irbyih9s;

abstract class DeskSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DeskSummary._({
    required this.totalTickets,
    required this.openTickets,
    required this.urgentTickets,
    required this.slaBreachedTickets,
    required this.resolvedTickets,
    required this.avgResolutionMinutes,
    required this.recentMessages,
    required this.cachedAt,
    required this.fromCache,
  });

  factory DeskSummary({
    required int totalTickets,
    required int openTickets,
    required int urgentTickets,
    required int slaBreachedTickets,
    required int resolvedTickets,
    required int avgResolutionMinutes,
    required List<_irbyih9s.TicketMessage> recentMessages,
    required DateTime cachedAt,
    required bool fromCache,
  }) = _DeskSummaryImpl;

  factory DeskSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return DeskSummary(
      totalTickets: jsonSerialization['totalTickets'] as int,
      openTickets: jsonSerialization['openTickets'] as int,
      urgentTickets: jsonSerialization['urgentTickets'] as int,
      slaBreachedTickets: jsonSerialization['slaBreachedTickets'] as int,
      resolvedTickets: jsonSerialization['resolvedTickets'] as int,
      avgResolutionMinutes: jsonSerialization['avgResolutionMinutes'] as int,
      recentMessages: _idvqitpb.Protocol()
          .deserialize<List<_irbyih9s.TicketMessage>>(
            jsonSerialization['recentMessages'],
          ),
      cachedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['cachedAt'],
      ),
      fromCache: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['fromCache'],
      ),
    );
  }

  int totalTickets;

  int openTickets;

  int urgentTickets;

  int slaBreachedTickets;

  int resolvedTickets;

  int avgResolutionMinutes;

  List<_irbyih9s.TicketMessage> recentMessages;

  DateTime cachedAt;

  bool fromCache;

  /// Returns a shallow copy of this [DeskSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DeskSummary copyWith({
    int? totalTickets,
    int? openTickets,
    int? urgentTickets,
    int? slaBreachedTickets,
    int? resolvedTickets,
    int? avgResolutionMinutes,
    List<_irbyih9s.TicketMessage>? recentMessages,
    DateTime? cachedAt,
    bool? fromCache,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DeskSummary',
      'totalTickets': totalTickets,
      'openTickets': openTickets,
      'urgentTickets': urgentTickets,
      'slaBreachedTickets': slaBreachedTickets,
      'resolvedTickets': resolvedTickets,
      'avgResolutionMinutes': avgResolutionMinutes,
      'recentMessages': recentMessages.toJson(valueToJson: (v) => v.toJson()),
      'cachedAt': cachedAt.toJson(),
      'fromCache': fromCache,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DeskSummary',
      'totalTickets': totalTickets,
      'openTickets': openTickets,
      'urgentTickets': urgentTickets,
      'slaBreachedTickets': slaBreachedTickets,
      'resolvedTickets': resolvedTickets,
      'avgResolutionMinutes': avgResolutionMinutes,
      'recentMessages': recentMessages.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'cachedAt': cachedAt.toJson(),
      'fromCache': fromCache,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DeskSummaryImpl extends DeskSummary {
  _DeskSummaryImpl({
    required int totalTickets,
    required int openTickets,
    required int urgentTickets,
    required int slaBreachedTickets,
    required int resolvedTickets,
    required int avgResolutionMinutes,
    required List<_irbyih9s.TicketMessage> recentMessages,
    required DateTime cachedAt,
    required bool fromCache,
  }) : super._(
         totalTickets: totalTickets,
         openTickets: openTickets,
         urgentTickets: urgentTickets,
         slaBreachedTickets: slaBreachedTickets,
         resolvedTickets: resolvedTickets,
         avgResolutionMinutes: avgResolutionMinutes,
         recentMessages: recentMessages,
         cachedAt: cachedAt,
         fromCache: fromCache,
       );

  /// Returns a shallow copy of this [DeskSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DeskSummary copyWith({
    int? totalTickets,
    int? openTickets,
    int? urgentTickets,
    int? slaBreachedTickets,
    int? resolvedTickets,
    int? avgResolutionMinutes,
    List<_irbyih9s.TicketMessage>? recentMessages,
    DateTime? cachedAt,
    bool? fromCache,
  }) {
    return DeskSummary(
      totalTickets: totalTickets ?? this.totalTickets,
      openTickets: openTickets ?? this.openTickets,
      urgentTickets: urgentTickets ?? this.urgentTickets,
      slaBreachedTickets: slaBreachedTickets ?? this.slaBreachedTickets,
      resolvedTickets: resolvedTickets ?? this.resolvedTickets,
      avgResolutionMinutes: avgResolutionMinutes ?? this.avgResolutionMinutes,
      recentMessages:
          recentMessages ??
          this.recentMessages.map((e0) => e0.copyWith()).toList(),
      cachedAt: cachedAt ?? this.cachedAt,
      fromCache: fromCache ?? this.fromCache,
    );
  }
}
