import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/relaydesk_service.dart';

/// Manages support queues, SLA policies, and canned agent responses.
class QueueEndpoint extends Endpoint {
  /// Lists all support queues with open ticket and SLA breach counts.
  Future<List<QueueOverview>> listQueues(Session session) async {
    final queues = await SupportQueue.db.find(
      session,
      orderBy: (t) => t.name,
    );
    final openTickets = await SupportTicket.db.find(
      session,
      where: (t) =>
          t.status.notEquals(TicketStatus.resolved) &
          t.status.notEquals(TicketStatus.closed),
    );
    final now = DateTime.now().toUtc();

    return queues.map((q) {
      final qTickets = openTickets.where((t) => t.queueId == q.id).toList();
      final breached = qTickets.where((t) => t.slaDueAt.isBefore(now)).length;
      return QueueOverview(
        queue: q,
        openTicketCount: qTickets.length,
        breachedSlaCount: breached,
      );
    }).toList();
  }

  /// Creates a new support queue with SLA targets (Admin/Agent only).
  Future<SupportQueue> createQueue(
    Session session, {
    required String authToken,
    required String name,
    required String description,
    required int slaFirstResponseMinutes,
    required int slaResolutionMinutes,
  }) async {
    await RelaydeskService.requireStaff(session, authToken);
    final trimmedName = name.trim();
    if (trimmedName.length < 2) {
      throw RelaydeskException(
        message: 'Queue name must be at least 2 characters.',
        code: 'INVALID_QUEUE_NAME',
      );
    }
    if (slaFirstResponseMinutes <= 0 || slaResolutionMinutes <= 0) {
      throw RelaydeskException(
        message: 'SLA targets must be positive minute values.',
        code: 'INVALID_SLA',
      );
    }

    var slug = RelaydeskService.slugify(trimmedName);
    final existing = await SupportQueue.db.findFirstRow(
      session,
      where: (t) => t.slug.equals(slug),
    );
    if (existing != null) {
      slug = '$slug-${DateTime.now().millisecondsSinceEpoch % 1000}';
    }

    final created = await SupportQueue.db.insertRow(
      session,
      SupportQueue(
        name: trimmedName,
        slug: slug,
        description: description.trim(),
        slaFirstResponseMinutes: slaFirstResponseMinutes,
        slaResolutionMinutes: slaResolutionMinutes,
        createdAt: DateTime.now().toUtc(),
      ),
    );
    await RelaydeskService.publishUpdate(
      session,
      kind: 'queue_updated',
      queueId: created.id,
      message: 'Created queue ${created.name}',
    );
    return created;
  }

  /// Lists canned replies for support staff.
  Future<List<CannedReply>> listCannedReplies(
    Session session, {
    required String authToken,
    String? search,
  }) async {
    await RelaydeskService.requireUser(session, authToken);
    final all = await CannedReply.db.find(
      session,
      orderBy: (t) => t.usageCount.desc(),
    );
    final query = search?.trim().toLowerCase() ?? '';
    if (query.isEmpty) return all;
    return all
        .where(
          (r) =>
              r.title.toLowerCase().contains(query) ||
              r.category.toLowerCase().contains(query) ||
              r.body.toLowerCase().contains(query),
        )
        .toList();
  }

  /// Creates a new canned reply (Agent/Admin only).
  Future<CannedReply> createCannedReply(
    Session session, {
    required String authToken,
    required String title,
    required String category,
    required String body,
  }) async {
    final user = await RelaydeskService.requireStaff(session, authToken);
    if (title.trim().length < 3 || body.trim().isEmpty) {
      throw RelaydeskException(
        message: 'Title and reply body are required.',
        code: 'INVALID_CANNED_REPLY',
      );
    }

    return await CannedReply.db.insertRow(
      session,
      CannedReply(
        title: title.trim(),
        category: category.trim().isEmpty ? 'General' : category.trim(),
        body: body.trim(),
        authorName: user.fullName,
        usageCount: 0,
        updatedAt: DateTime.now().toUtc(),
      ),
    );
  }
}
