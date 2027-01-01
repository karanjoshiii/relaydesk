import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/relaydesk_service.dart';

/// Provides desk KPIs, Redis caching, demo seeding, and real-time updates.
class DeskEndpoint extends Endpoint {
  /// Returns desk metrics scoped to the authenticated user (Customers see their own tickets; staff see all).
  Future<DeskSummary> getSummary(
    Session session, {
    required String authToken,
  }) async {
    final user = await RelaydeskService.requireUser(session, authToken);
    final isStaff = user.role == 'Agent' || user.role == 'Admin';

    if (isStaff) {
      DeskSummary? cached;
      try {
        cached = await session.caches.global.get<DeskSummary>(
          '${RelaydeskService.summaryCachePrefix}:staff',
        );
      } catch (_) {
        cached = await session.caches.local.get<DeskSummary>(
          '${RelaydeskService.summaryCachePrefix}:staff',
        );
      }
      if (cached != null) {
        return cached.copyWith(fromCache: true);
      }
    }

    final allTickets = isStaff
        ? await SupportTicket.db.find(session)
        : await SupportTicket.db.find(
            session,
            where: (t) => t.customerId.equals(user.id),
          );

    final open = allTickets
        .where(
          (t) =>
              t.status != TicketStatus.resolved &&
              t.status != TicketStatus.closed,
        )
        .toList();
    final urgentCount =
        open.where((t) => t.priority == TicketPriority.urgent).length;
    final now = DateTime.now().toUtc();
    final slaBreached = open.where((t) => t.slaDueAt.isBefore(now)).length;
    final resolved = allTickets
        .where(
          (t) =>
              t.status == TicketStatus.resolved ||
              t.status == TicketStatus.closed,
        )
        .toList();

    int avgResolution = 0;
    final withResolvedAt = resolved.where((t) => t.resolvedAt != null).toList();
    if (withResolvedAt.isNotEmpty) {
      final totalMins = withResolvedAt.fold<int>(
        0,
        (sum, t) => sum + t.resolvedAt!.difference(t.createdAt).inMinutes.abs(),
      );
      avgResolution = (totalMins / withResolvedAt.length).round();
    }

    final ticketIds = allTickets.map((t) => t.id!).toSet();
    final recentAll = await TicketMessage.db.find(
      session,
      orderBy: (t) => t.createdAt.desc(),
      limit: 20,
    );
    final recentMessages = recentAll
        .where((m) {
          if (!isStaff && (m.isInternal || !ticketIds.contains(m.ticketId))) {
            return false;
          }
          return true;
        })
        .take(8)
        .toList();

    final summary = DeskSummary(
      totalTickets: allTickets.length,
      openTickets: open.length,
      urgentTickets: urgentCount,
      slaBreachedTickets: slaBreached,
      resolvedTickets: resolved.length,
      avgResolutionMinutes: avgResolution,
      recentMessages: recentMessages,
      cachedAt: now,
      fromCache: false,
    );

    if (isStaff) {
      try {
        await session.caches.global.put(
          '${RelaydeskService.summaryCachePrefix}:staff',
          summary,
          lifetime: RelaydeskService.summaryCacheTtl,
        );
      } catch (_) {
        await session.caches.local.put(
          '${RelaydeskService.summaryCachePrefix}:staff',
          summary,
          lifetime: RelaydeskService.summaryCacheTtl,
        );
      }
    }

    return summary;
  }

  /// Idempotently seeds realistic demo data if empty.
  Future<bool> seedDemoData(Session session) async {
    return await RelaydeskService.seedDemoDataIfEmpty(session);
  }

  /// Streams live ticket and queue updates to connected clients.
  Stream<DeskStreamUpdate> streamUpdates(Session session) async* {
    final stream = session.messages.createStream<DeskStreamUpdate>(
      RelaydeskService.streamChannel,
    );
    await for (final update in stream) {
      yield update;
    }
  }
}
