/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:relaydesk_client/src/protocol/auth_response.dart' as _id7enlso;
import 'package:relaydesk_client/src/protocol/canned_reply.dart' as _izn2fiez;
import 'package:relaydesk_client/src/protocol/desk_stream_update.dart'
    as _iayzf1zd;
import 'package:relaydesk_client/src/protocol/desk_summary.dart' as _i81oz2wf;
import 'package:relaydesk_client/src/protocol/greetings/greeting.dart'
    as _irhr8d7g;
import 'package:relaydesk_client/src/protocol/queue_overview.dart' as _ixk406u1;
import 'package:relaydesk_client/src/protocol/support_queue.dart' as _ik0ynpy3;
import 'package:relaydesk_client/src/protocol/support_ticket.dart' as _it09x7ib;
import 'package:relaydesk_client/src/protocol/ticket_detail.dart' as _igd1z7ey;
import 'package:relaydesk_client/src/protocol/ticket_message.dart' as _iwuure1y;
import 'package:relaydesk_client/src/protocol/ticket_priority.dart'
    as _i52t5wi6;
import 'package:relaydesk_client/src/protocol/ticket_status.dart' as _i4a6fc23;
import 'package:relaydesk_client/src/protocol/user_profile.dart' as _iad66922;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// Handles user registration, sign-in, session validation, and sign-out.
/// {@category Endpoint}
class EndpointAuth extends _isc.EndpointRef {
  EndpointAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'auth';

  /// Registers a new user account in PostgreSQL and returns an active session token.
  _ida.Future<_id7enlso.AuthResponse> signUp({
    required String fullName,
    required String email,
    required String password,
    required String role,
  }) => caller.callServerEndpoint<_id7enlso.AuthResponse>(
    'auth',
    'signUp',
    {
      'fullName': fullName,
      'email': email,
      'password': password,
      'role': role,
    },
  );

  /// Authenticates an existing user by email and password.
  _ida.Future<_id7enlso.AuthResponse> signIn({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_id7enlso.AuthResponse>(
    'auth',
    'signIn',
    {
      'email': email,
      'password': password,
    },
  );

  /// Validates an active session token and returns the user profile.
  _ida.Future<_iad66922.UserProfile?> me(String token) =>
      caller.callServerEndpoint<_iad66922.UserProfile?>(
        'auth',
        'me',
        {'token': token},
      );

  /// Revokes an active session token.
  _ida.Future<bool> signOut(String token) => caller.callServerEndpoint<bool>(
    'auth',
    'signOut',
    {'token': token},
  );

  /// Lists Agents and Admins available for ticket assignment.
  _ida.Future<List<_iad66922.UserProfile>> listAgents() =>
      caller.callServerEndpoint<List<_iad66922.UserProfile>>(
        'auth',
        'listAgents',
        {},
      );
}

/// Provides desk KPIs, Redis caching, demo seeding, and real-time updates.
/// {@category Endpoint}
class EndpointDesk extends _isc.EndpointRef {
  EndpointDesk(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'desk';

  /// Returns desk metrics scoped to the authenticated user (Customers see their own tickets; staff see all).
  _ida.Future<_i81oz2wf.DeskSummary> getSummary({required String authToken}) =>
      caller.callServerEndpoint<_i81oz2wf.DeskSummary>(
        'desk',
        'getSummary',
        {'authToken': authToken},
      );

  /// Idempotently seeds realistic demo data if empty.
  _ida.Future<bool> seedDemoData() => caller.callServerEndpoint<bool>(
    'desk',
    'seedDemoData',
    {},
  );

  /// Streams live ticket and queue updates to connected clients.
  _ida.Stream<_iayzf1zd.DeskStreamUpdate> streamUpdates() =>
      caller.callStreamingServerEndpoint<
        _ida.Stream<_iayzf1zd.DeskStreamUpdate>,
        _iayzf1zd.DeskStreamUpdate
      >(
        'desk',
        'streamUpdates',
        {},
        {},
      );
}

/// Manages support queues, SLA policies, and canned agent responses.
/// {@category Endpoint}
class EndpointQueue extends _isc.EndpointRef {
  EndpointQueue(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'queue';

  /// Lists all support queues with open ticket and SLA breach counts.
  _ida.Future<List<_ixk406u1.QueueOverview>> listQueues() =>
      caller.callServerEndpoint<List<_ixk406u1.QueueOverview>>(
        'queue',
        'listQueues',
        {},
      );

  /// Creates a new support queue with SLA targets (Admin/Agent only).
  _ida.Future<_ik0ynpy3.SupportQueue> createQueue({
    required String authToken,
    required String name,
    required String description,
    required int slaFirstResponseMinutes,
    required int slaResolutionMinutes,
  }) => caller.callServerEndpoint<_ik0ynpy3.SupportQueue>(
    'queue',
    'createQueue',
    {
      'authToken': authToken,
      'name': name,
      'description': description,
      'slaFirstResponseMinutes': slaFirstResponseMinutes,
      'slaResolutionMinutes': slaResolutionMinutes,
    },
  );

  /// Lists canned replies for support staff.
  _ida.Future<List<_izn2fiez.CannedReply>> listCannedReplies({
    required String authToken,
    String? search,
  }) => caller.callServerEndpoint<List<_izn2fiez.CannedReply>>(
    'queue',
    'listCannedReplies',
    {
      'authToken': authToken,
      'search': search,
    },
  );

  /// Creates a new canned reply (Agent/Admin only).
  _ida.Future<_izn2fiez.CannedReply> createCannedReply({
    required String authToken,
    required String title,
    required String category,
    required String body,
  }) => caller.callServerEndpoint<_izn2fiez.CannedReply>(
    'queue',
    'createCannedReply',
    {
      'authToken': authToken,
      'title': title,
      'category': category,
      'body': body,
    },
  );
}

/// Manages support tickets, replies, internal notes, and SLA-aware workflows.
/// {@category Endpoint}
class EndpointTicket extends _isc.EndpointRef {
  EndpointTicket(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'ticket';

  /// Lists tickets scoped by user role (Customers see their own; Agents/Admins see all).
  _ida.Future<List<_it09x7ib.SupportTicket>> listTickets({
    required String authToken,
    String? search,
    _i4a6fc23.TicketStatus? statusFilter,
    _i52t5wi6.TicketPriority? priorityFilter,
    int? queueId,
  }) => caller.callServerEndpoint<List<_it09x7ib.SupportTicket>>(
    'ticket',
    'listTickets',
    {
      'authToken': authToken,
      'search': search,
      'statusFilter': statusFilter,
      'priorityFilter': priorityFilter,
      'queueId': queueId,
    },
  );

  /// Fetches full ticket details; hides internal agent notes from Customer accounts.
  _ida.Future<_igd1z7ey.TicketDetail> getTicketDetail({
    required String authToken,
    required int ticketId,
  }) => caller.callServerEndpoint<_igd1z7ey.TicketDetail>(
    'ticket',
    'getTicketDetail',
    {
      'authToken': authToken,
      'ticketId': ticketId,
    },
  );

  /// Creates a new support ticket and calculates its SLA due timestamp from the queue policy.
  _ida.Future<_it09x7ib.SupportTicket> createTicket({
    required String authToken,
    required String subject,
    required String description,
    required _i52t5wi6.TicketPriority priority,
    required int queueId,
    required String tags,
  }) => caller.callServerEndpoint<_it09x7ib.SupportTicket>(
    'ticket',
    'createTicket',
    {
      'authToken': authToken,
      'subject': subject,
      'description': description,
      'priority': priority,
      'queueId': queueId,
      'tags': tags,
    },
  );

  /// Adds a public reply or internal agent note to a ticket.
  _ida.Future<_iwuure1y.TicketMessage> addReply({
    required String authToken,
    required int ticketId,
    required String body,
    required bool isInternal,
  }) => caller.callServerEndpoint<_iwuure1y.TicketMessage>(
    'ticket',
    'addReply',
    {
      'authToken': authToken,
      'ticketId': ticketId,
      'body': body,
      'isInternal': isInternal,
    },
  );

  /// Assigns a ticket to an Agent/Admin (staff only).
  _ida.Future<_it09x7ib.SupportTicket> assignAgent({
    required String authToken,
    required int ticketId,
    required int agentId,
  }) => caller.callServerEndpoint<_it09x7ib.SupportTicket>(
    'ticket',
    'assignAgent',
    {
      'authToken': authToken,
      'ticketId': ticketId,
      'agentId': agentId,
    },
  );

  /// Updates ticket status (staff can set any status; customers can reopen or close their own).
  _ida.Future<_it09x7ib.SupportTicket> updateStatus({
    required String authToken,
    required int ticketId,
    required _i4a6fc23.TicketStatus nextStatus,
  }) => caller.callServerEndpoint<_it09x7ib.SupportTicket>(
    'ticket',
    'updateStatus',
    {
      'authToken': authToken,
      'ticketId': ticketId,
      'nextStatus': nextStatus,
    },
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_irhr8d7g.Greeting> hello(String name) =>
      caller.callServerEndpoint<_irhr8d7g.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointAuth auth = EndpointAuth(this);

  late final EndpointDesk desk = EndpointDesk(this);

  late final EndpointQueue queue = EndpointQueue(this);

  late final EndpointTicket ticket = EndpointTicket(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'auth': auth,
    'desk': desk,
    'queue': queue,
    'ticket': ticket,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {};
}
