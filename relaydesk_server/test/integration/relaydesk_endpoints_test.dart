import 'package:relaydesk_server/src/generated/protocol.dart';
import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given RelayDesk endpoints', (sessionBuilder, endpoints) {
    test('auth signUp, signIn, me, signOut and role guards work', () async {
      // Unauthenticated summary request must fail.
      await expectLater(
        () => endpoints.desk.getSummary(
          sessionBuilder,
          authToken: 'bad-token',
        ),
        throwsA(isA<RelaydeskException>()),
      );

      final customer = await endpoints.auth.signUp(
        sessionBuilder,
        fullName: 'Kiran Patel',
        email: 'kiran@client.io',
        password: 'Password123!',
        role: 'Customer',
      );
      expect(customer.user.role, 'Customer');

      final agent = await endpoints.auth.signUp(
        sessionBuilder,
        fullName: 'Neha Singh',
        email: 'neha@relaydesk.dev',
        password: 'Password123!',
        role: 'Agent',
      );
      expect(agent.user.role, 'Agent');

      // Customer cannot create a queue (staff-only).
      await expectLater(
        () => endpoints.queue.createQueue(
          sessionBuilder,
          authToken: customer.token,
          name: 'Blocked Queue',
          description: 'Not allowed',
          slaFirstResponseMinutes: 15,
          slaResolutionMinutes: 60,
        ),
        throwsA(isA<RelaydeskException>()),
      );

      final me = await endpoints.auth.me(sessionBuilder, customer.token);
      expect(me?.email, 'kiran@client.io');

      final out = await endpoints.auth.signOut(sessionBuilder, customer.token);
      expect(out, isTrue);

      final meAfter = await endpoints.auth.me(sessionBuilder, customer.token);
      expect(meAfter, isNull);
    });

    test('seedDemoData, caching, and role-scoped visibility work', () async {
      final first = await endpoints.desk.seedDemoData(sessionBuilder);
      expect(first, isTrue);
      final second = await endpoints.desk.seedDemoData(sessionBuilder);
      expect(second, isFalse);

      final adminAuth = await endpoints.auth.signIn(
        sessionBuilder,
        email: 'rohan@relaydesk.dev',
        password: 'Relay@123',
      );
      final customerAuth = await endpoints.auth.signIn(
        sessionBuilder,
        email: 'ananya@acme.io',
        password: 'Relay@123',
      );

      final summary1 = await endpoints.desk.getSummary(
        sessionBuilder,
        authToken: adminAuth.token,
      );
      expect(summary1.totalTickets, 4);
      expect(summary1.openTickets, 3);
      expect(summary1.urgentTickets, 1);
      expect(summary1.slaBreachedTickets, 1);
      expect(summary1.fromCache, isFalse);

      final summary2 = await endpoints.desk.getSummary(
        sessionBuilder,
        authToken: adminAuth.token,
      );
      expect(summary2.fromCache, isTrue);

      // Customer sees only public messages on their ticket, not internal notes.
      final customerTickets = await endpoints.ticket.listTickets(
        sessionBuilder,
        authToken: customerAuth.token,
      );
      expect(customerTickets.length, 4);

      final t1 = customerTickets.firstWhere((t) => t.code == 'RD-101');
      final customerView = await endpoints.ticket.getTicketDetail(
        sessionBuilder,
        authToken: customerAuth.token,
        ticketId: t1.id!,
      );
      expect(customerView.messages.any((m) => m.isInternal), isFalse);

      final staffView = await endpoints.ticket.getTicketDetail(
        sessionBuilder,
        authToken: adminAuth.token,
        ticketId: t1.id!,
      );
      expect(staffView.messages.any((m) => m.isInternal), isTrue);
    });

    test('ticket creation, assignment, replies, and status transitions work',
        () async {
      final agent = await endpoints.auth.signUp(
        sessionBuilder,
        fullName: 'Vikram Rao',
        email: 'vikram@relaydesk.dev',
        password: 'Password123!',
        role: 'Agent',
      );
      final customer = await endpoints.auth.signUp(
        sessionBuilder,
        fullName: 'Sana Khan',
        email: 'sana@startup.co',
        password: 'Password123!',
        role: 'Customer',
      );

      final queue = await endpoints.queue.createQueue(
        sessionBuilder,
        authToken: agent.token,
        name: 'Enterprise Support',
        description: 'Dedicated SLA queue',
        slaFirstResponseMinutes: 15,
        slaResolutionMinutes: 120,
      );

      final ticket = await endpoints.ticket.createTicket(
        sessionBuilder,
        authToken: customer.token,
        subject: 'SSO login redirect loop on EU region',
        description: 'Users are redirected back to /login after SAML POST.',
        priority: TicketPriority.urgent,
        queueId: queue.id!,
        tags: 'sso,eu',
      );
      expect(ticket.code, startsWith('RD-'));
      expect(ticket.status, TicketStatus.open);

      // Customer cannot post internal notes.
      await expectLater(
        () => endpoints.ticket.addReply(
          sessionBuilder,
          authToken: customer.token,
          ticketId: ticket.id!,
          body: 'Internal attempt',
          isInternal: true,
        ),
        throwsA(isA<RelaydeskException>()),
      );

      final assigned = await endpoints.ticket.assignAgent(
        sessionBuilder,
        authToken: agent.token,
        ticketId: ticket.id!,
        agentId: agent.user.id,
      );
      expect(assigned.assignedAgentName, 'Vikram Rao');
      expect(assigned.status, TicketStatus.inProgress);

      await endpoints.ticket.addReply(
        sessionBuilder,
        authToken: agent.token,
        ticketId: ticket.id!,
        body: 'We updated the ACS callback URL on your tenant.',
        isInternal: false,
      );

      final resolved = await endpoints.ticket.updateStatus(
        sessionBuilder,
        authToken: agent.token,
        ticketId: ticket.id!,
        nextStatus: TicketStatus.resolved,
      );
      expect(resolved.status, TicketStatus.resolved);
      expect(resolved.resolvedAt, isNotNull);
    });

    test('canned replies creation and search work', () async {
      final agent = await endpoints.auth.signUp(
        sessionBuilder,
        fullName: 'Devika Joshi',
        email: 'devika@relaydesk.dev',
        password: 'Password123!',
        role: 'Admin',
      );

      final created = await endpoints.queue.createCannedReply(
        sessionBuilder,
        authToken: agent.token,
        title: 'MFA Recovery Steps',
        category: 'Security',
        body: 'Please verify your backup recovery code in Settings > Security.',
      );
      expect(created.id, isNotNull);

      final results = await endpoints.queue.listCannedReplies(
        sessionBuilder,
        authToken: agent.token,
        search: 'MFA',
      );
      expect(results.length, 1);
      expect(results.first.title, 'MFA Recovery Steps');
    });
  });
}
