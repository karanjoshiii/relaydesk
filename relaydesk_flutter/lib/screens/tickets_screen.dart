// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../theme/relaydesk_theme.dart';
import '../widgets/desk_badges.dart';

class TicketsScreen extends StatefulWidget {
  const TicketsScreen({
    super.key,
    required this.tickets,
    required this.queues,
    required this.onOpenTicket,
    required this.onCreateTicket,
  });

  final List<SupportTicket> tickets;
  final List<QueueOverview> queues;
  final void Function(int ticketId) onOpenTicket;
  final VoidCallback onCreateTicket;

  @override
  State<TicketsScreen> createState() => _TicketsScreenState();
}

class _TicketsScreenState extends State<TicketsScreen> {
  final _searchCtrl = TextEditingController();
  TicketStatus? _statusFilter;
  TicketPriority? _priorityFilter;
  int? _queueFilter;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final queueById = {for (final q in widget.queues) q.queue.id!: q.queue};
    final query = _searchCtrl.text.trim().toLowerCase();

    final filtered = widget.tickets.where((t) {
      if (_statusFilter != null && t.status != _statusFilter) return false;
      if (_priorityFilter != null && t.priority != _priorityFilter) return false;
      if (_queueFilter != null && t.queueId != _queueFilter) return false;
      if (query.isNotEmpty) {
        final match = t.code.toLowerCase().contains(query) ||
            t.subject.toLowerCase().contains(query) ||
            t.customerName.toLowerCase().contains(query) ||
            t.tags.toLowerCase().contains(query);
        if (!match) return false;
      }
      return true;
    }).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Support Tickets',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Search, filter by SLA priority, and open conversations.',
                      style: TextStyle(fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: widget.onCreateTicket,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('New Ticket'),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              SizedBox(
                width: 240,
                child: TextField(
                  controller: _searchCtrl,
                  decoration: const InputDecoration(
                    hintText: 'Search code, subject, tag...',
                    prefixIcon: Icon(Icons.search, size: 18),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
              ),
              SizedBox(
                width: 170,
                child: DropdownButtonFormField<TicketPriority?>(
                  initialValue: _priorityFilter,
                  decoration: const InputDecoration(labelText: 'Priority'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All')),
                    ...TicketPriority.values.map(
                      (p) => DropdownMenuItem(
                        value: p,
                        child: Text(RelaydeskTheme.priorityLabel(p)),
                      ),
                    ),
                  ],
                  onChanged: (v) => setState(() => _priorityFilter = v),
                ),
              ),
              SizedBox(
                width: 190,
                child: DropdownButtonFormField<TicketStatus?>(
                  initialValue: _statusFilter,
                  decoration: const InputDecoration(labelText: 'Status'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All')),
                    ...TicketStatus.values.map(
                      (s) => DropdownMenuItem(
                        value: s,
                        child: Text(RelaydeskTheme.statusLabel(s)),
                      ),
                    ),
                  ],
                  onChanged: (v) => setState(() => _statusFilter = v),
                ),
              ),
              SizedBox(
                width: 190,
                child: DropdownButtonFormField<int?>(
                  initialValue: _queueFilter,
                  decoration: const InputDecoration(labelText: 'Queue'),
                  items: [
                    const DropdownMenuItem(value: null, child: Text('All')),
                    ...widget.queues.map(
                      (q) => DropdownMenuItem(
                        value: q.queue.id,
                        child: Text(q.queue.name),
                      ),
                    ),
                  ],
                  onChanged: (v) => setState(() => _queueFilter = v),
                ),
              ),
              TextButton.icon(
                onPressed: () => setState(() {
                  _searchCtrl.clear();
                  _statusFilter = null;
                  _priorityFilter = null;
                  _queueFilter = null;
                }),
                icon: const Icon(Icons.refresh, size: 16),
                label: const Text('Reset'),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: filtered.isEmpty
                ? const EmptyDeskView(
                    icon: Icons.inbox_outlined,
                    title: 'No matching tickets',
                    message: 'Clear filters or submit a new support ticket.',
                  )
                : ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final t = filtered[index];
                      final qName = queueById[t.queueId]?.name ?? 'Queue';
                      return Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => widget.onOpenTicket(t.id!),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      t.code,
                                      style: RelaydeskTheme.mono(context),
                                    ),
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
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  t.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    color: RelaydeskTheme.secondaryText(context),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Wrap(
                                  spacing: 16,
                                  runSpacing: 4,
                                  children: [
                                    Text('Queue: $qName'),
                                    Text('Customer: ${t.customerName}'),
                                    Text(
                                      'Agent: ${t.assignedAgentName ?? 'Unassigned'}',
                                    ),
                                    if (t.tags.isNotEmpty)
                                      Text(
                                        'Tags: ${t.tags}',
                                        style: RelaydeskTheme.mono(context),
                                      ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
