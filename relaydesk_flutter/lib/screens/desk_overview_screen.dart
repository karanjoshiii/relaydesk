// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../theme/relaydesk_theme.dart';
import '../widgets/desk_badges.dart';

class DeskOverviewScreen extends StatelessWidget {
  const DeskOverviewScreen({
    super.key,
    required this.summary,
    required this.queues,
    required this.tickets,
    required this.isStaff,
    required this.onOpenTicket,
    required this.onOpenTicketsTab,
  });

  final DeskSummary summary;
  final List<QueueOverview> queues;
  final List<SupportTicket> tickets;
  final bool isStaff;
  final void Function(int ticketId) onOpenTicket;
  final VoidCallback onOpenTicketsTab;

  @override
  Widget build(BuildContext context) {
    final active = tickets
        .where(
          (t) =>
              t.status != TicketStatus.resolved &&
              t.status != TicketStatus.closed,
        )
        .toList();
    final queueById = {for (final q in queues) q.queue.id!: q.queue};

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isStaff ? 'Triage Desk Overview' : 'My Support Overview',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isStaff
                          ? 'SLA compliance, urgent queue load, and recent customer replies.'
                          : 'Track your active requests, SLA targets, and agent replies.',
                      style: const TextStyle(fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              Text(
                summary.fromCache ? 'Cached (Redis/Local)' : 'Live DB Query',
                style: RelaydeskTheme.mono(context, fontSize: 11.5),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth >= 900
                  ? 4
                  : (constraints.maxWidth >= 540 ? 2 : 1);
              final w = (constraints.maxWidth - (cols - 1) * 12) / cols;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      title: 'Open Tickets',
                      value: '${summary.openTickets}',
                      subtitle: '${summary.totalTickets} total in scope',
                      valueColor: RelaydeskColors.openColor,
                    ),
                  ),
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      title: 'Urgent Priority',
                      value: '${summary.urgentTickets}',
                      subtitle: 'Requires immediate triage',
                      valueColor: summary.urgentTickets > 0
                          ? RelaydeskColors.urgentColor
                          : RelaydeskColors.resolvedColor,
                    ),
                  ),
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      title: 'SLA Breached',
                      value: '${summary.slaBreachedTickets}',
                      subtitle: 'Past queue target deadline',
                      valueColor: summary.slaBreachedTickets > 0
                          ? RelaydeskColors.urgentColor
                          : RelaydeskColors.resolvedColor,
                    ),
                  ),
                  SizedBox(
                    width: w,
                    child: MetricCard(
                      title: 'Avg Resolution Time',
                      value: '${summary.avgResolutionMinutes}m',
                      subtitle: '${summary.resolvedTickets} resolved tickets',
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Text(
                'Active Ticket Queue',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const Spacer(),
              TextButton(
                onPressed: onOpenTicketsTab,
                child: const Text('View All Tickets'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (active.isEmpty)
            const EmptyDeskView(
              icon: Icons.check_circle_outline,
              title: 'Queue Clear',
              message: 'No open support tickets at the moment.',
            )
          else
            ...active.take(5).map((t) {
              final qName = queueById[t.queueId]?.name ?? 'Queue';
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => onOpenTicket(t.id!),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(t.code, style: RelaydeskTheme.mono(context)),
                              const SizedBox(width: 8),
                              TicketPriorityBadge(priority: t.priority),
                              const SizedBox(width: 8),
                              TicketStatusBadge(status: t.status),
                              const Spacer(),
                              Text(
                                RelaydeskTheme.formatSlaRemaining(t),
                                style: RelaydeskTheme.mono(context),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            t.subject,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$qName · Customer: ${t.customerName} · Agent: ${t.assignedAgentName ?? 'Unassigned'}',
                            style: TextStyle(
                              fontSize: 13,
                              color: RelaydeskTheme.secondaryText(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
