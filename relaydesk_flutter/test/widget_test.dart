// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:relaydesk/theme/relaydesk_theme.dart';
import 'package:relaydesk/widgets/desk_badges.dart';
import 'package:relaydesk_client/relaydesk_client.dart';

void main() {
  testWidgets('RelayDesk status badges and metric card render cleanly',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: RelaydeskTheme.light(),
        home: const Scaffold(
          body: Column(
            children: [
              MetricCard(
                title: 'Open Tickets',
                value: '3',
                subtitle: '4 total in scope',
              ),
              TicketStatusBadge(status: TicketStatus.inProgress),
              TicketPriorityBadge(priority: TicketPriority.urgent),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Open Tickets'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('In Progress'), findsOneWidget);
    expect(find.text('Urgent'), findsOneWidget);
  });
}
