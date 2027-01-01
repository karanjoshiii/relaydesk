import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../client.dart';
import '../theme/relaydesk_theme.dart';
import '../widgets/ticket_detail_dialog.dart';
import '../widgets/ticket_dialogs.dart';
import 'canned_replies_screen.dart';
import 'desk_overview_screen.dart';
import 'queues_screen.dart';
import 'tickets_screen.dart';

class DeskShell extends StatefulWidget {
  const DeskShell({
    super.key,
    required this.auth,
    required this.onSignOut,
    required this.isDark,
    required this.onToggleTheme,
  });

  final AuthResponse auth;
  final VoidCallback onSignOut;
  final bool isDark;
  final VoidCallback onToggleTheme;

  @override
  State<DeskShell> createState() => _DeskShellState();
}

class _DeskShellState extends State<DeskShell> {
  int _tabIndex = 0;
  bool _loading = true;
  String? _error;
  bool _streamConnected = false;
  StreamSubscription<DeskStreamUpdate>? _streamSub;

  DeskSummary? _summary;
  List<QueueOverview> _queues = [];
  List<SupportTicket> _tickets = [];
  List<CannedReply> _cannedReplies = [];
  List<UserProfile> _agents = [];

  bool get _isStaff =>
      widget.auth.user.role == 'Agent' || widget.auth.user.role == 'Admin';

  @override
  void initState() {
    super.initState();
    _loadAll();
    _connectStream();
  }

  @override
  void dispose() {
    _streamSub?.cancel();
    super.dispose();
  }

  void _connectStream() {
    _streamSub?.cancel();
    try {
      _streamSub = client.desk.streamUpdates().listen(
        (_) {
          if (mounted) {
            setState(() => _streamConnected = true);
            _loadAll(silent: true);
          }
        },
        onError: (_) {
          if (mounted) setState(() => _streamConnected = false);
        },
        onDone: () {
          if (mounted) setState(() => _streamConnected = false);
        },
      );
      setState(() => _streamConnected = true);
    } catch (_) {
      setState(() => _streamConnected = false);
    }
  }

  Future<void> _loadAll({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _error = null;
      });
    }
    try {
      final token = widget.auth.token;
      final results = await Future.wait([
        client.desk.getSummary(authToken: token),
        client.queue.listQueues(),
        client.ticket.listTickets(authToken: token),
        client.queue.listCannedReplies(authToken: token),
        client.auth.listAgents(),
      ]);
      if (!mounted) return;
      setState(() {
        _summary = results[0] as DeskSummary;
        _queues = results[1] as List<QueueOverview>;
        _tickets = results[2] as List<SupportTicket>;
        _cannedReplies = results[3] as List<CannedReply>;
        _agents = results[4] as List<UserProfile>;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  Future<void> _openCreateTicket() async {
    if (_queues.isEmpty) return;
    final created = await showDialog<SupportTicket>(
      context: context,
      builder: (_) => CreateTicketDialog(
        authToken: widget.auth.token,
        queues: _queues.map((q) => q.queue).toList(),
      ),
    );
    if (created != null) {
      await _loadAll(silent: true);
    }
  }

  void _openTicketDetail(int ticketId) {
    showDialog(
      context: context,
      builder: (_) => TicketDetailDialog(
        auth: widget.auth,
        ticketId: ticketId,
        agents: _agents,
        cannedReplies: _cannedReplies,
        onChanged: () => _loadAll(silent: true),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width >= 900;
    final user = widget.auth.user;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        scrolledUnderElevation: 0,
        shape: Border(
          bottom: BorderSide(color: RelaydeskTheme.borderColor(context)),
        ),
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: RelaydeskColors.accent,
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Icon(
                Icons.support_agent,
                color: Colors.white,
                size: 17,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'RelayDesk',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(width: 12),
            if (isWide)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: _streamConnected
                      ? RelaydeskColors.resolvedBg
                      : RelaydeskColors.waitingBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  _streamConnected ? 'Live Stream' : 'Manual Sync',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: _streamConnected
                        ? RelaydeskColors.resolvedColor
                        : RelaydeskColors.waitingColor,
                  ),
                ),
              ),
          ],
        ),
        actions: [
          if (isWide) ...[
            Text(
              '${user.fullName} (${user.role})',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: RelaydeskTheme.secondaryText(context),
              ),
            ),
            const SizedBox(width: 8),
          ],
          IconButton(
            tooltip: 'Refresh',
            onPressed: () => _loadAll(),
            icon: const Icon(Icons.refresh),
          ),
          IconButton(
            tooltip: widget.isDark ? 'Light mode' : 'Dark mode',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDark ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: widget.onSignOut,
            icon: const Icon(Icons.logout),
          ),
          const SizedBox(width: 6),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FilledButton.icon(
              onPressed: _queues.isEmpty ? null : _openCreateTicket,
              icon: const Icon(Icons.add, size: 17),
              label: const Text('New Ticket'),
            ),
          ),
        ],
      ),
      body: Row(
        children: [
          if (isWide)
            NavigationRail(
              selectedIndex: _tabIndex,
              onDestinationSelected: (i) => setState(() => _tabIndex = i),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  selectedIcon: Icon(Icons.dashboard),
                  label: Text('Overview'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.confirmation_number_outlined),
                  selectedIcon: Icon(Icons.confirmation_number),
                  label: Text('Tickets'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.layers_outlined),
                  selectedIcon: Icon(Icons.layers),
                  label: Text('Queues'),
                ),
                NavigationRailDestination(
                  icon: Icon(Icons.quickreply_outlined),
                  selectedIcon: Icon(Icons.quickreply),
                  label: Text('Macros'),
                ),
              ],
            ),
          if (isWide)
            VerticalDivider(
              width: 1,
              color: RelaydeskTheme.borderColor(context),
            ),
          Expanded(child: _buildBody()),
        ],
      ),
      bottomNavigationBar: isWide
          ? null
          : NavigationBar(
              selectedIndex: _tabIndex,
              onDestinationSelected: (i) => setState(() => _tabIndex = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.dashboard_outlined),
                  label: 'Overview',
                ),
                NavigationDestination(
                  icon: Icon(Icons.confirmation_number_outlined),
                  label: 'Tickets',
                ),
                NavigationDestination(
                  icon: Icon(Icons.layers_outlined),
                  label: 'Queues',
                ),
                NavigationDestination(
                  icon: Icon(Icons.quickreply_outlined),
                  label: 'Macros',
                ),
              ],
            ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(_error!, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  _loadAll();
                  _connectStream();
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    switch (_tabIndex) {
      case 0:
        return DeskOverviewScreen(
          summary: _summary!,
          queues: _queues,
          tickets: _tickets,
          isStaff: _isStaff,
          onOpenTicket: _openTicketDetail,
          onOpenTicketsTab: () => setState(() => _tabIndex = 1),
        );
      case 1:
        return TicketsScreen(
          tickets: _tickets,
          queues: _queues,
          onOpenTicket: _openTicketDetail,
          onCreateTicket: _openCreateTicket,
        );
      case 2:
        return QueuesScreen(
          authToken: widget.auth.token,
          queues: _queues,
          isStaff: _isStaff,
          onRefresh: () => _loadAll(silent: true),
        );
      case 3:
      default:
        return CannedRepliesScreen(
          authToken: widget.auth.token,
          replies: _cannedReplies,
          isStaff: _isStaff,
          onRefresh: () => _loadAll(silent: true),
        );
    }
  }
}
