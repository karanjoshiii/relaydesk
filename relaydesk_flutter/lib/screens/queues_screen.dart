// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../theme/relaydesk_theme.dart';
import '../widgets/desk_badges.dart';
import '../widgets/ticket_dialogs.dart';

class QueuesScreen extends StatelessWidget {
  const QueuesScreen({
    super.key,
    required this.authToken,
    required this.queues,
    required this.isStaff,
    required this.onRefresh,
  });

  final String authToken;
  final List<QueueOverview> queues;
  final bool isStaff;
  final Future<void> Function() onRefresh;

  Future<void> _openCreate(BuildContext context) async {
    final created = await showDialog<SupportQueue>(
      context: context,
      builder: (_) => CreateQueueDialog(authToken: authToken),
    );
    if (created != null) {
      await onRefresh();
    }
  }

  @override
  Widget build(BuildContext context) {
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
                      'Support Queues & SLA Policies',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Response and resolution targets configured per support team.',
                      style: TextStyle(fontSize: 13.5),
                    ),
                  ],
                ),
              ),
              if (isStaff)
                FilledButton.icon(
                  onPressed: () => _openCreate(context),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('New Queue'),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: queues.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final qo = queues[index];
                final q = qo.queue;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                q.name,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            DeskPill(
                              label: '${qo.openTicketCount} open',
                              fg: RelaydeskColors.openColor,
                              bg: RelaydeskColors.openBg,
                            ),
                            const SizedBox(width: 8),
                            DeskPill(
                              label: '${qo.breachedSlaCount} breached',
                              fg: qo.breachedSlaCount > 0
                                  ? RelaydeskColors.urgentColor
                                  : RelaydeskColors.resolvedColor,
                              bg: qo.breachedSlaCount > 0
                                  ? RelaydeskColors.urgentBg
                                  : RelaydeskColors.resolvedBg,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          q.description,
                          style: TextStyle(
                            fontSize: 13.5,
                            color: RelaydeskTheme.secondaryText(context),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'First Response SLA: ${q.slaFirstResponseMinutes}m · Resolution SLA: ${q.slaResolutionMinutes}m',
                          style: RelaydeskTheme.mono(context),
                        ),
                      ],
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
