import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/relaydesk_service.dart';

/// Manages support tickets, replies, internal notes, and SLA-aware workflows.
class TicketEndpoint extends Endpoint {
  /// Lists tickets scoped by user role (Customers see their own; Agents/Admins see all).
  Future<List<SupportTicket>> listTickets(
    Session session, {
    required String authToken,
    String? search,
    TicketStatus? statusFilter,
    TicketPriority? priorityFilter,
    int? queueId,
  }) async {
    final user = await RelaydeskService.requireUser(session, authToken);
    final isStaff = user.role == 'Agent' || user.role == 'Admin';

    final all = isStaff
        ? await SupportTicket.db.find(
            session,
            orderBy: (t) => t.updatedAt.desc(),
          )
        : await SupportTicket.db.find(
            session,
            where: (t) => t.customerId.equals(user.id),
            orderBy: (t) => t.updatedAt.desc(),
          );

    final query = search?.trim().toLowerCase() ?? '';
    return all.where((t) {
      if (statusFilter != null && t.status != statusFilter) return false;
      if (priorityFilter != null && t.priority != priorityFilter) return false;
      if (queueId != null && t.queueId != queueId) return false;
      if (query.isNotEmpty) {
        final match = t.code.toLowerCase().contains(query) ||
            t.subject.toLowerCase().contains(query) ||
            t.customerName.toLowerCase().contains(query) ||
            t.tags.toLowerCase().contains(query) ||
            (t.assignedAgentName?.toLowerCase().contains(query) ?? false);
        if (!match) return false;
      }
      return true;
    }).toList();
  }

  /// Fetches full ticket details; hides internal agent notes from Customer accounts.
  Future<TicketDetail> getTicketDetail(
    Session session, {
    required String authToken,
    required int ticketId,
  }) async {
    final user = await RelaydeskService.requireUser(session, authToken);
    final isStaff = user.role == 'Agent' || user.role == 'Admin';

    final ticket = await SupportTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw RelaydeskException(
        message: 'Ticket #$ticketId was not found.',
        code: 'TICKET_NOT_FOUND',
      );
    }
    if (!isStaff && ticket.customerId != user.id) {
      throw RelaydeskException(
        message: 'You do not have permission to view this ticket.',
        code: 'FORBIDDEN',
      );
    }

    final queue = await SupportQueue.db.findById(session, ticket.queueId);
    if (queue == null) {
      throw RelaydeskException(
        message: 'Support queue #${ticket.queueId} was not found.',
        code: 'QUEUE_NOT_FOUND',
      );
    }

    final allMessages = await TicketMessage.db.find(
      session,
      where: (t) => t.ticketId.equals(ticketId),
      orderBy: (t) => t.createdAt.asc(),
    );

    final visibleMessages = isStaff
        ? allMessages
        : allMessages.where((m) => !m.isInternal).toList();

    return TicketDetail(
      ticket: ticket,
      queue: queue,
      messages: visibleMessages,
    );
  }

  /// Creates a new support ticket and calculates its SLA due timestamp from the queue policy.
  Future<SupportTicket> createTicket(
    Session session, {
    required String authToken,
    required String subject,
    required String description,
    required TicketPriority priority,
    required int queueId,
    String tags = '',
  }) async {
    final user = await RelaydeskService.requireUser(session, authToken);
    final trimmedSubject = subject.trim();
    final trimmedDesc = description.trim();

    if (trimmedSubject.length < 4) {
      throw RelaydeskException(
        message: 'Subject must be at least 4 characters.',
        code: 'INVALID_SUBJECT',
      );
    }
    if (trimmedDesc.isEmpty) {
      throw RelaydeskException(
        message: 'Ticket description is required.',
        code: 'MISSING_DESCRIPTION',
      );
    }

    final queue = await SupportQueue.db.findById(session, queueId);
    if (queue == null) {
      throw RelaydeskException(
        message: 'Support queue #$queueId was not found.',
        code: 'QUEUE_NOT_FOUND',
      );
    }

    final now = DateTime.now().toUtc();
    final slaMultiplier = priority == TicketPriority.urgent
        ? 0.5
        : (priority == TicketPriority.high ? 0.75 : 1.0);
    final slaMinutes =
        (queue.slaResolutionMinutes * slaMultiplier).round().clamp(15, 10080);
    final code = await RelaydeskService.nextTicketCode(session);

    final created = await SupportTicket.db.insertRow(
      session,
      SupportTicket(
        code: code,
        subject: trimmedSubject,
        description: trimmedDesc,
        priority: priority,
        status: TicketStatus.open,
        queueId: queueId,
        customerId: user.id,
        customerName: user.fullName,
        tags: tags.trim(),
        slaDueAt: now.add(Duration(minutes: slaMinutes)),
        createdAt: now,
        updatedAt: now,
      ),
    );

    await TicketMessage.db.insertRow(
      session,
      TicketMessage(
        ticketId: created.id!,
        authorId: user.id,
        authorName: user.fullName,
        authorRole: user.role,
        body: trimmedDesc,
        isInternal: false,
        createdAt: now,
      ),
    );

    await RelaydeskService.invalidateSummaryCache(session);
    await RelaydeskService.publishUpdate(
      session,
      kind: 'ticket_created',
      ticketId: created.id,
      queueId: queueId,
      message: '${created.code}: ${created.subject}',
    );
    return created;
  }

  /// Adds a public reply or internal agent note to a ticket.
  Future<TicketMessage> addReply(
    Session session, {
    required String authToken,
    required int ticketId,
    required String body,
    bool isInternal = false,
  }) async {
    final user = await RelaydeskService.requireUser(session, authToken);
    final isStaff = user.role == 'Agent' || user.role == 'Admin';

    final ticket = await SupportTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw RelaydeskException(
        message: 'Ticket #$ticketId was not found.',
        code: 'TICKET_NOT_FOUND',
      );
    }
    if (!isStaff && ticket.customerId != user.id) {
      throw RelaydeskException(
        message: 'You cannot reply to another customer\'s ticket.',
        code: 'FORBIDDEN',
      );
    }
    if (isInternal && !isStaff) {
      throw RelaydeskException(
        message: 'Only Agents or Admins can post internal notes.',
        code: 'FORBIDDEN',
      );
    }

    final trimmedBody = body.trim();
    if (trimmedBody.isEmpty) {
      throw RelaydeskException(
        message: 'Reply body cannot be empty.',
        code: 'EMPTY_REPLY',
      );
    }

    final now = DateTime.now().toUtc();
    final msg = await TicketMessage.db.insertRow(
      session,
      TicketMessage(
        ticketId: ticketId,
        authorId: user.id,
        authorName: user.fullName,
        authorRole: user.role,
        body: trimmedBody,
        isInternal: isInternal,
        createdAt: now,
      ),
    );

    if (isStaff && !isInternal && ticket.firstResponseAt == null) {
      ticket.firstResponseAt = now;
    }
    if (!isStaff && ticket.status == TicketStatus.waitingOnCustomer) {
      ticket.status = TicketStatus.inProgress;
    }
    ticket.updatedAt = now;
    await SupportTicket.db.updateRow(session, ticket);

    await RelaydeskService.invalidateSummaryCache(session);
    await RelaydeskService.publishUpdate(
      session,
      kind: 'reply_added',
      ticketId: ticketId,
      queueId: ticket.queueId,
      message: '${user.fullName} replied on ${ticket.code}',
    );
    return msg;
  }

  /// Assigns a ticket to an Agent/Admin (staff only).
  Future<SupportTicket> assignAgent(
    Session session, {
    required String authToken,
    required int ticketId,
    required int agentId,
  }) async {
    await RelaydeskService.requireStaff(session, authToken);
    final ticket = await SupportTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw RelaydeskException(
        message: 'Ticket #$ticketId was not found.',
        code: 'TICKET_NOT_FOUND',
      );
    }

    final agent = await AppUser.db.findById(session, agentId);
    if (agent == null || (agent.role != 'Agent' && agent.role != 'Admin')) {
      throw RelaydeskException(
        message: 'Selected user is not an Agent or Admin.',
        code: 'INVALID_AGENT',
      );
    }

    ticket.assignedAgentId = agent.id;
    ticket.assignedAgentName = agent.fullName;
    if (ticket.status == TicketStatus.open) {
      ticket.status = TicketStatus.inProgress;
    }
    ticket.updatedAt = DateTime.now().toUtc();

    final updated = await SupportTicket.db.updateRow(session, ticket);
    await RelaydeskService.invalidateSummaryCache(session);
    await RelaydeskService.publishUpdate(
      session,
      kind: 'ticket_updated',
      ticketId: updated.id,
      queueId: updated.queueId,
      message: '${updated.code} assigned to ${agent.fullName}',
    );
    return updated;
  }

  /// Updates ticket status (staff can set any status; customers can reopen or close their own).
  Future<SupportTicket> updateStatus(
    Session session, {
    required String authToken,
    required int ticketId,
    required TicketStatus nextStatus,
  }) async {
    final user = await RelaydeskService.requireUser(session, authToken);
    final isStaff = user.role == 'Agent' || user.role == 'Admin';

    final ticket = await SupportTicket.db.findById(session, ticketId);
    if (ticket == null) {
      throw RelaydeskException(
        message: 'Ticket #$ticketId was not found.',
        code: 'TICKET_NOT_FOUND',
      );
    }
    if (!isStaff) {
      if (ticket.customerId != user.id) {
        throw RelaydeskException(
          message: 'You do not have permission to update this ticket.',
          code: 'FORBIDDEN',
        );
      }
      if (nextStatus != TicketStatus.closed && nextStatus != TicketStatus.open) {
        throw RelaydeskException(
          message: 'Customers can only close or reopen their own tickets.',
          code: 'FORBIDDEN',
        );
      }
    }

    final now = DateTime.now().toUtc();
    ticket.status = nextStatus;
    if (nextStatus == TicketStatus.resolved ||
        nextStatus == TicketStatus.closed) {
      ticket.resolvedAt ??= now;
    } else if (nextStatus == TicketStatus.open ||
        nextStatus == TicketStatus.inProgress) {
      ticket.resolvedAt = null;
    }
    ticket.updatedAt = now;

    final updated = await SupportTicket.db.updateRow(session, ticket);
    await RelaydeskService.invalidateSummaryCache(session);
    await RelaydeskService.publishUpdate(
      session,
      kind: 'ticket_updated',
      ticketId: updated.id,
      queueId: updated.queueId,
      message: '${updated.code} moved to ${nextStatus.name}',
    );
    return updated;
  }
}
