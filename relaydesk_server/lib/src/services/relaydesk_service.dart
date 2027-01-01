import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Shared business logic for RelayDesk authentication, SLA computation, caching, and live updates.
class RelaydeskService {
  static const String summaryCachePrefix = 'relaydesk:summary';
  static const String streamChannel = 'relaydesk_updates';
  static const Duration summaryCacheTtl = Duration(seconds: 30);

  /// Generates a cryptographically random hex string.
  static String generateRandomHex(int byteLength) {
    final rng = Random.secure();
    final bytes = List<int>.generate(byteLength, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  /// Hashes a password with a per-user salt using SHA-256 stretching.
  static String hashPassword(String password, String salt) {
    List<int> digest = utf8.encode('$salt:$password');
    for (var i = 0; i < 1000; i++) {
      digest = sha256.convert(digest).bytes;
    }
    return sha256.convert(digest).toString();
  }

  /// Converts an [AppUser] database row into a safe [UserProfile].
  static UserProfile toUserProfile(AppUser user) {
    return UserProfile(
      id: user.id!,
      fullName: user.fullName,
      email: user.email,
      role: user.role,
      createdAt: user.createdAt,
    );
  }

  /// Looks up an authenticated user by session token, returning null if invalid or expired.
  static Future<UserProfile?> findUserByToken(
    Session session,
    String token,
  ) async {
    final trimmed = token.trim();
    if (trimmed.isEmpty) return null;

    final sessionRow = await AuthSessionToken.db.findFirstRow(
      session,
      where: (t) => t.token.equals(trimmed),
    );
    if (sessionRow == null) return null;
    if (sessionRow.expiresAt.isBefore(DateTime.now().toUtc())) {
      await AuthSessionToken.db.deleteRow(session, sessionRow);
      return null;
    }

    final user = await AppUser.db.findById(session, sessionRow.userId);
    if (user == null) return null;
    return toUserProfile(user);
  }

  /// Enforces authentication and returns the signed-in [UserProfile].
  static Future<UserProfile> requireUser(
    Session session,
    String authToken,
  ) async {
    final user = await findUserByToken(session, authToken);
    if (user == null) {
      throw RelaydeskException(
        message: 'Authentication required. Please sign in to continue.',
        code: 'UNAUTHORIZED',
      );
    }
    return user;
  }

  /// Enforces that the signed-in user is an Agent or Admin.
  static Future<UserProfile> requireStaff(
    Session session,
    String authToken,
  ) async {
    final user = await requireUser(session, authToken);
    if (user.role != 'Agent' && user.role != 'Admin') {
      throw RelaydeskException(
        message: 'Agent or Admin permissions are required for this action.',
        code: 'FORBIDDEN',
      );
    }
    return user;
  }

  /// Invalidates cached desk summary keys.
  static Future<void> invalidateSummaryCache(Session session) async {
    await session.caches.local.invalidateKey('$summaryCachePrefix:staff');
    try {
      await session.caches.global.invalidateKey('$summaryCachePrefix:staff');
    } catch (_) {
      // Redis may be disabled in local test environments.
    }
  }

  /// Broadcasts a real-time update to connected clients.
  static Future<void> publishUpdate(
    Session session, {
    required String kind,
    int? ticketId,
    int? queueId,
    required String message,
  }) async {
    final update = DeskStreamUpdate(
      kind: kind,
      ticketId: ticketId,
      queueId: queueId,
      message: message,
      timestamp: DateTime.now().toUtc(),
    );
    try {
      await session.messages.postMessage(streamChannel, update);
    } catch (_) {
      // Ignore if message bus is unavailable.
    }
  }

  /// Generates a URL-friendly slug from a queue name.
  static String slugify(String input) {
    final lower = input.trim().toLowerCase();
    final replaced = lower.replaceAll(RegExp(r'[^a-z0-9]+'), '-');
    return replaced.replaceAll(RegExp(r'^-+|-+$'), '');
  }

  /// Generates the next sequential ticket code such as RD-101.
  static Future<String> nextTicketCode(Session session) async {
    final existing = await SupportTicket.db.find(
      session,
      orderBy: (t) => t.id.desc(),
      limit: 1,
    );
    final nextNum = existing.isEmpty ? 101 : 101 + (existing.first.id ?? 0);
    return 'RD-$nextNum';
  }

  /// Seeds realistic demo users, queues, tickets, messages, and canned replies if empty.
  static Future<bool> seedDemoDataIfEmpty(Session session) async {
    final now = DateTime.now().toUtc();

    final existingUsers = await AppUser.db.count(session);
    late AppUser agentRohan;
    late AppUser agentMeera;
    late AppUser customerAnanya;

    if (existingUsers == 0) {
      const demoPass = 'Relay@123';
      final s1 = generateRandomHex(16);
      final s2 = generateRandomHex(16);
      final s3 = generateRandomHex(16);

      agentRohan = await AppUser.db.insertRow(
        session,
        AppUser(
          fullName: 'Rohan Mehta',
          email: 'rohan@relaydesk.dev',
          passwordHash: hashPassword(demoPass, s1),
          passwordSalt: s1,
          role: 'Admin',
          createdAt: now,
        ),
      );
      agentMeera = await AppUser.db.insertRow(
        session,
        AppUser(
          fullName: 'Meera Krishnan',
          email: 'meera@relaydesk.dev',
          passwordHash: hashPassword(demoPass, s2),
          passwordSalt: s2,
          role: 'Agent',
          createdAt: now,
        ),
      );
      customerAnanya = await AppUser.db.insertRow(
        session,
        AppUser(
          fullName: 'Ananya Verma',
          email: 'ananya@acme.io',
          passwordHash: hashPassword(demoPass, s3),
          passwordSalt: s3,
          role: 'Customer',
          createdAt: now,
        ),
      );
    } else {
      final queues = await SupportQueue.db.count(session);
      if (queues > 0) return false;
      final users = await AppUser.db.find(session);
      agentRohan = users.firstWhere(
        (u) => u.role == 'Admin' || u.role == 'Agent',
        orElse: () => users.first,
      );
      agentMeera = users.last;
      customerAnanya = users.firstWhere(
        (u) => u.role == 'Customer',
        orElse: () => users.first,
      );
    }

    final existingQueues = await SupportQueue.db.count(session);
    if (existingQueues > 0) return false;

    final billingQueue = await SupportQueue.db.insertRow(
      session,
      SupportQueue(
        name: 'Billing & Invoices',
        slug: 'billing-invoices',
        description: 'Subscription renewals, GST invoices, and refund requests.',
        slaFirstResponseMinutes: 30,
        slaResolutionMinutes: 240,
        createdAt: now.subtract(const Duration(days: 60)),
      ),
    );

    final apiQueue = await SupportQueue.db.insertRow(
      session,
      SupportQueue(
        name: 'API & Webhooks',
        slug: 'api-webhooks',
        description: 'OAuth tokens, rate limits, and outbound webhook retries.',
        slaFirstResponseMinutes: 15,
        slaResolutionMinutes: 120,
        createdAt: now.subtract(const Duration(days: 60)),
      ),
    );

    final securityQueue = await SupportQueue.db.insertRow(
      session,
      SupportQueue(
        name: 'Account & SSO',
        slug: 'account-sso',
        description: 'SAML configuration, MFA resets, and workspace roles.',
        slaFirstResponseMinutes: 20,
        slaResolutionMinutes: 180,
        createdAt: now.subtract(const Duration(days: 45)),
      ),
    );

    final t1 = await SupportTicket.db.insertRow(
      session,
      SupportTicket(
        code: 'RD-101',
        subject: 'Webhook signature verification failing on v2 events',
        description:
            'Our staging receiver started rejecting HMAC headers after rotating the signing secret.',
        priority: TicketPriority.urgent,
        status: TicketStatus.inProgress,
        queueId: apiQueue.id!,
        customerId: customerAnanya.id!,
        customerName: customerAnanya.fullName,
        assignedAgentId: agentMeera.id,
        assignedAgentName: agentMeera.fullName,
        tags: 'webhooks,hmac,v2',
        firstResponseAt: now.subtract(const Duration(minutes: 18)),
        slaDueAt: now.add(const Duration(minutes: 85)),
        createdAt: now.subtract(const Duration(minutes: 35)),
        updatedAt: now.subtract(const Duration(minutes: 10)),
      ),
    );

    final t2 = await SupportTicket.db.insertRow(
      session,
      SupportTicket(
        code: 'RD-102',
        subject: 'Duplicate charge on annual Pro plan renewal',
        description:
            'Invoice #INV-8841 appears twice on our corporate card statement for December.',
        priority: TicketPriority.high,
        status: TicketStatus.open,
        queueId: billingQueue.id!,
        customerId: customerAnanya.id!,
        customerName: customerAnanya.fullName,
        assignedAgentId: agentRohan.id,
        assignedAgentName: agentRohan.fullName,
        tags: 'billing,refund',
        slaDueAt: now.subtract(const Duration(minutes: 12)), // SLA breached demo
        createdAt: now.subtract(const Duration(hours: 4, minutes: 12)),
        updatedAt: now.subtract(const Duration(hours: 1)),
      ),
    );

    final t3 = await SupportTicket.db.insertRow(
      session,
      SupportTicket(
        code: 'RD-103',
        subject: 'Okta SAML metadata XML import returning 422',
        description:
            'Uploading our new IdP certificate fails validation when ACS URL uses custom port.',
        priority: TicketPriority.medium,
        status: TicketStatus.waitingOnCustomer,
        queueId: securityQueue.id!,
        customerId: customerAnanya.id!,
        customerName: customerAnanya.fullName,
        assignedAgentId: agentRohan.id,
        assignedAgentName: agentRohan.fullName,
        tags: 'sso,saml',
        firstResponseAt: now.subtract(const Duration(hours: 2)),
        slaDueAt: now.add(const Duration(hours: 3)),
        createdAt: now.subtract(const Duration(hours: 3)),
        updatedAt: now.subtract(const Duration(hours: 1, minutes: 30)),
      ),
    );

    final t4 = await SupportTicket.db.insertRow(
      session,
      SupportTicket(
        code: 'RD-104',
        subject: 'Need higher burst rate limit for bulk CSV export',
        description:
            'Requesting temporary bump from 120 req/min to 300 req/min during Q4 audit.',
        priority: TicketPriority.low,
        status: TicketStatus.resolved,
        queueId: apiQueue.id!,
        customerId: customerAnanya.id!,
        customerName: customerAnanya.fullName,
        assignedAgentId: agentMeera.id,
        assignedAgentName: agentMeera.fullName,
        tags: 'rate-limit,audit',
        firstResponseAt: now.subtract(const Duration(days: 1, hours: 3)),
        slaDueAt: now.subtract(const Duration(days: 1, hours: 1)),
        resolvedAt: now.subtract(const Duration(days: 1, hours: 2, minutes: 15)),
        createdAt: now.subtract(const Duration(days: 1, hours: 3, minutes: 20)),
        updatedAt: now.subtract(const Duration(days: 1, hours: 2, minutes: 15)),
      ),
    );

    await TicketMessage.db.insert(session, [
      TicketMessage(
        ticketId: t1.id!,
        authorId: customerAnanya.id!,
        authorName: customerAnanya.fullName,
        authorRole: customerAnanya.role,
        body:
            'We rotated the secret at 14:10 UTC and all incoming webhook checks started returning 401.',
        isInternal: false,
        createdAt: now.subtract(const Duration(minutes: 35)),
      ),
      TicketMessage(
        ticketId: t1.id!,
        authorId: agentMeera.id!,
        authorName: agentMeera.fullName,
        authorRole: agentMeera.role,
        body:
            'Checked delivery logs: customer endpoint is verifying against raw parsed JSON instead of raw request bytes.',
        isInternal: true,
        createdAt: now.subtract(const Duration(minutes: 22)),
      ),
      TicketMessage(
        ticketId: t1.id!,
        authorId: agentMeera.id!,
        authorName: agentMeera.fullName,
        authorRole: agentMeera.role,
        body:
            'Hi Ananya — please make sure your middleware computes the HMAC-SHA256 digest over the raw UTF-8 request body before JSON parsing.',
        isInternal: false,
        createdAt: now.subtract(const Duration(minutes: 18)),
      ),
      TicketMessage(
        ticketId: t2.id!,
        authorId: customerAnanya.id!,
        authorName: customerAnanya.fullName,
        authorRole: customerAnanya.role,
        body: 'Attached both transaction references ending in 4419 and 4420.',
        isInternal: false,
        createdAt: now.subtract(const Duration(hours: 4, minutes: 12)),
      ),
      TicketMessage(
        ticketId: t3.id!,
        authorId: agentRohan.id!,
        authorName: agentRohan.fullName,
        authorRole: agentRohan.role,
        body:
            'Could you share the EntityID line from your metadata XML? Custom ports are supported only on HTTPS.',
        isInternal: false,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      TicketMessage(
        ticketId: t4.id!,
        authorId: agentMeera.id!,
        authorName: agentMeera.fullName,
        authorRole: agentMeera.role,
        body:
            'Enabled 300 req/min burst quota for 14 days on workspace acme-prod.',
        isInternal: false,
        createdAt: now.subtract(const Duration(days: 1, hours: 2, minutes: 15)),
      ),
    ]);

    await CannedReply.db.insert(session, [
      CannedReply(
        title: 'Webhook Raw Body Verification Guide',
        category: 'API',
        body:
            'Please compute the HMAC-SHA256 signature over the raw unparsed request body bytes and compare using a constant-time equality check.',
        authorName: agentMeera.fullName,
        usageCount: 14,
        updatedAt: now.subtract(const Duration(days: 4)),
      ),
      CannedReply(
        title: 'Duplicate Charge Refund Initiated',
        category: 'Billing',
        body:
            'We confirmed the duplicate authorization and initiated a full refund. It will reflect on your card statement within 3–5 business days.',
        authorName: agentRohan.fullName,
        usageCount: 9,
        updatedAt: now.subtract(const Duration(days: 6)),
      ),
      CannedReply(
        title: 'Request HAR & Request-ID',
        category: 'Diagnostics',
        body:
            'To investigate further, please reply with the `X-Request-Id` response header or a redacted HAR capture from your browser network tab.',
        authorName: agentRohan.fullName,
        usageCount: 22,
        updatedAt: now.subtract(const Duration(days: 2)),
      ),
    ]);

    await invalidateSummaryCache(session);
    return true;
  }
}
