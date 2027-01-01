// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

import '../theme/relaydesk_theme.dart';

class DeskPill extends StatelessWidget {
  const DeskPill({
    super.key,
    required this.label,
    required this.fg,
    required this.bg,
  });

  final String label;
  final Color fg;
  final Color bg;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
      decoration: BoxDecoration(
        color: isDark ? fg.withValues(alpha: 0.16) : bg,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: fg.withValues(alpha: isDark ? 0.45 : 0.25),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: isDark ? Colors.white.withValues(alpha: 0.92) : fg,
        ),
      ),
    );
  }
}

class TicketStatusBadge extends StatelessWidget {
  const TicketStatusBadge({super.key, required this.status});

  final TicketStatus status;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case TicketStatus.open:
        return const DeskPill(
          label: 'Open',
          fg: RelaydeskColors.openColor,
          bg: RelaydeskColors.openBg,
        );
      case TicketStatus.inProgress:
        return const DeskPill(
          label: 'In Progress',
          fg: RelaydeskColors.progressColor,
          bg: RelaydeskColors.progressBg,
        );
      case TicketStatus.waitingOnCustomer:
        return const DeskPill(
          label: 'Waiting on Customer',
          fg: RelaydeskColors.waitingColor,
          bg: RelaydeskColors.waitingBg,
        );
      case TicketStatus.resolved:
        return const DeskPill(
          label: 'Resolved',
          fg: RelaydeskColors.resolvedColor,
          bg: RelaydeskColors.resolvedBg,
        );
      case TicketStatus.closed:
        return const DeskPill(
          label: 'Closed',
          fg: RelaydeskColors.inkSecondary,
          bg: Color(0xFFF4F4F5),
        );
    }
  }
}

class TicketPriorityBadge extends StatelessWidget {
  const TicketPriorityBadge({super.key, required this.priority});

  final TicketPriority priority;

  @override
  Widget build(BuildContext context) {
    switch (priority) {
      case TicketPriority.urgent:
        return const DeskPill(
          label: 'Urgent',
          fg: RelaydeskColors.urgentColor,
          bg: RelaydeskColors.urgentBg,
        );
      case TicketPriority.high:
        return const DeskPill(
          label: 'High',
          fg: RelaydeskColors.waitingColor,
          bg: RelaydeskColors.waitingBg,
        );
      case TicketPriority.medium:
        return const DeskPill(
          label: 'Medium',
          fg: RelaydeskColors.openColor,
          bg: RelaydeskColors.openBg,
        );
      case TicketPriority.low:
        return const DeskPill(
          label: 'Low',
          fg: RelaydeskColors.inkSecondary,
          bg: Color(0xFFF4F4F5),
        );
    }
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    this.valueColor,
  });

  final String title;
  final String value;
  final String subtitle;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: RelaydeskTheme.secondaryText(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: valueColor,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: RelaydeskTheme.secondaryText(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EmptyDeskView extends StatelessWidget {
  const EmptyDeskView({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 36, color: RelaydeskTheme.secondaryText(context)),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: RelaydeskTheme.secondaryText(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
