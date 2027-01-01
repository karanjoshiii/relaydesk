// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../client.dart';
import '../theme/relaydesk_theme.dart';
import 'desk_badges.dart';

class TicketDetailDialog extends StatefulWidget {
  const TicketDetailDialog({
    super.key,
    required this.auth,
    required this.ticketId,
    required this.agents,
    required this.cannedReplies,
    required this.onChanged,
  });

  final AuthResponse auth;
  final int ticketId;
  final List<UserProfile> agents;
  final List<CannedReply> cannedReplies;
  final VoidCallback onChanged;

  @override
  State<TicketDetailDialog> createState() => _TicketDetailDialogState();
}

class _TicketDetailDialogState extends State<TicketDetailDialog> {
  TicketDetail? _detail;
  bool _loading = true;
  String? _error;
  bool _busy = false;
  bool _isInternal = false;
  final _replyCtrl = TextEditingController();

  bool get _isStaff =>
      widget.auth.user.role == 'Agent' || widget.auth.user.role == 'Admin';

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _replyCtrl.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final detail = await client.ticket.getTicketDetail(
        authToken: widget.auth.token,
        ticketId: widget.ticketId,
      );
      if (mounted) {
        setState(() {
          _detail = detail;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  Future<void> _sendReply() async {
    final text = _replyCtrl.text.trim();
    if (text.isEmpty) return;
    setState(() => _busy = true);
    try {
      await client.ticket.addReply(
        authToken: widget.auth.token,
        ticketId: widget.ticketId,
        body: text,
        isInternal: _isStaff && _isInternal,
      );
      _replyCtrl.clear();
      widget.onChanged();
      await _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e')),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _assign(int agentId) async {
    setState(() => _busy = true);
    try {
      await client.ticket.assignAgent(
        authToken: widget.auth.token,
        ticketId: widget.ticketId,
        agentId: agentId,
      );
      widget.onChanged();
      await _load();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _changeStatus(TicketStatus status) async {
    setState(() => _busy = true);
    try {
      await client.ticket.updateStatus(
        authToken: widget.auth.token,
        ticketId: widget.ticketId,
        nextStatus: status,
      );
      widget.onChanged();
      await _load();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 880, maxHeight: 760),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(_error!),
                  )
                : _buildBody(context, _detail!),
      ),
    );
  }

  Widget _buildBody(BuildContext context, TicketDetail detail) {
    final t = detail.ticket;
    final q = detail.queue;
    final slaText = RelaydeskTheme.formatSlaRemaining(t);
    final allowedStatuses = _isStaff
        ? TicketStatus.values
        : [TicketStatus.open, TicketStatus.closed];

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: RelaydeskTheme.borderColor(context)),
            ),
          ),
          child: Row(
            children: [
              Text(t.code, style: RelaydeskTheme.mono(context, fontSize: 14)),
              const SizedBox(width: 10),
              TicketPriorityBadge(priority: t.priority),
              const SizedBox(width: 8),
              TicketStatusBadge(status: t.status),
              const SizedBox(width: 10),
              Text(
                slaText,
                style: RelaydeskTheme.mono(context, fontSize: 12),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.subject,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 16,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text('Queue: ${q.name}'),
                    Text('Customer: ${t.customerName}'),
                    if (_isStaff)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('Agent: '),
                          DropdownButton<int>(
                            value: widget.agents.any(
                              (a) => a.id == t.assignedAgentId,
                            )
                                ? t.assignedAgentId
                                : null,
                            hint: Text(t.assignedAgentName ?? 'Unassigned'),
                            underline: const SizedBox.shrink(),
                            items: widget.agents
                                .map(
                                  (a) => DropdownMenuItem(
                                    value: a.id,
                                    child: Text(a.fullName),
                                  ),
                                )
                                .toList(),
                            onChanged: _busy
                                ? null
                                : (v) {
                                    if (v != null) _assign(v);
                                  },
                          ),
                        ],
                      )
                    else
                      Text('Agent: ${t.assignedAgentName ?? 'Unassigned'}'),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('Status: '),
                        DropdownButton<TicketStatus>(
                          value: allowedStatuses.contains(t.status)
                              ? t.status
                              : null,
                          hint: Text(RelaydeskTheme.statusLabel(t.status)),
                          underline: const SizedBox.shrink(),
                          items: allowedStatuses
                              .map(
                                (s) => DropdownMenuItem(
                                  value: s,
                                  child: Text(RelaydeskTheme.statusLabel(s)),
                                ),
                              )
                              .toList(),
                          onChanged: _busy
                              ? null
                              : (v) {
                                  if (v != null && v != t.status) {
                                    _changeStatus(v);
                                  }
                                },
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                const Text(
                  'Conversation Thread',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                ...detail.messages.map((m) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      color: m.isInternal
                          ? RelaydeskColors.waitingBg.withValues(alpha: 0.45)
                          : null,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  m.authorName,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13.5,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  m.authorRole,
                                  style: RelaydeskTheme.mono(context,
                                      fontSize: 11),
                                ),
                                if (m.isInternal) ...[
                                  const SizedBox(width: 8),
                                  const DeskPill(
                                    label: 'Internal Note',
                                    fg: RelaydeskColors.waitingColor,
                                    bg: RelaydeskColors.waitingBg,
                                  ),
                                ],
                                const Spacer(),
                                Text(
                                  RelaydeskTheme.formatRelative(m.createdAt),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:
                                        RelaydeskTheme.secondaryText(context),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text(
                              m.body,
                              style: const TextStyle(fontSize: 14, height: 1.45),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: RelaydeskTheme.borderColor(context)),
            ),
          ),
          child: Column(
            children: [
              if (_isStaff && widget.cannedReplies.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      const Text(
                        'Insert Canned Reply:',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: widget.cannedReplies.map((cr) {
                              return Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: ActionChip(
                                  label: Text(cr.title),
                                  onPressed: () {
                                    _replyCtrl.text = cr.body;
                                  },
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _replyCtrl,
                      decoration: InputDecoration(
                        hintText: _isStaff && _isInternal
                            ? 'Add internal note (hidden from customer)...'
                            : 'Write a reply...',
                      ),
                      onSubmitted: (_) => _sendReply(),
                    ),
                  ),
                  if (_isStaff) ...[
                    const SizedBox(width: 8),
                    FilterChip(
                      label: const Text('Internal'),
                      selected: _isInternal,
                      onSelected: (v) => setState(() => _isInternal = v),
                    ),
                  ],
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _busy ? null : _sendReply,
                    child: const Text('Send'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
