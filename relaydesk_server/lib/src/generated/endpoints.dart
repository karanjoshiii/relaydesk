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
import 'package:relaydesk_server/src/generated/ticket_priority.dart'
    as _ixgz6asg;
import 'package:relaydesk_server/src/generated/ticket_status.dart' as _icn48kyf;
import 'package:serverpod/serverpod.dart' as _is;
import '../endpoints/auth_endpoint.dart' as _iyggisn2;
import '../endpoints/desk_endpoint.dart' as _isnuj8i8;
import '../endpoints/queue_endpoint.dart' as _iu1irfsk;
import '../endpoints/ticket_endpoint.dart' as _isjz18to;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'auth': _iyggisn2.AuthEndpoint()
        ..initialize(
          server,
          'auth',
          null,
        ),
      'desk': _isnuj8i8.DeskEndpoint()
        ..initialize(
          server,
          'desk',
          null,
        ),
      'queue': _iu1irfsk.QueueEndpoint()
        ..initialize(
          server,
          'queue',
          null,
        ),
      'ticket': _isjz18to.TicketEndpoint()
        ..initialize(
          server,
          'ticket',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['auth'] = _is.EndpointConnector(
      name: 'auth',
      endpoint: endpoints['auth']!,
      methodConnectors: {
        'signUp': _is.MethodConnector(
          name: 'signUp',
          params: {
            'fullName': _is.ParameterDescription(
              name: 'fullName',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).signUp(
                session,
                fullName: params['fullName'],
                email: params['email'],
                password: params['password'],
                role: params['role'],
              ),
        ),
        'signIn': _is.MethodConnector(
          name: 'signIn',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).signIn(
                session,
                email: params['email'],
                password: params['password'],
              ),
        ),
        'me': _is.MethodConnector(
          name: 'me',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).me(
                session,
                params['token'],
              ),
        ),
        'signOut': _is.MethodConnector(
          name: 'signOut',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint).signOut(
                session,
                params['token'],
              ),
        ),
        'listAgents': _is.MethodConnector(
          name: 'listAgents',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['auth'] as _iyggisn2.AuthEndpoint)
                  .listAgents(session),
        ),
      },
    );
    connectors['desk'] = _is.EndpointConnector(
      name: 'desk',
      endpoint: endpoints['desk']!,
      methodConnectors: {
        'getSummary': _is.MethodConnector(
          name: 'getSummary',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['desk'] as _isnuj8i8.DeskEndpoint).getSummary(
                    session,
                    authToken: params['authToken'],
                  ),
        ),
        'seedDemoData': _is.MethodConnector(
          name: 'seedDemoData',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['desk'] as _isnuj8i8.DeskEndpoint)
                  .seedDemoData(session),
        ),
        'streamUpdates': _is.MethodStreamConnector(
          name: 'streamUpdates',
          params: {},
          streamParams: {},
          returnType: _is.MethodStreamReturnType.streamType,
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
                Map<String, Stream> streamParams,
              ) => (endpoints['desk'] as _isnuj8i8.DeskEndpoint).streamUpdates(
                session,
              ),
        ),
      },
    );
    connectors['queue'] = _is.EndpointConnector(
      name: 'queue',
      endpoint: endpoints['queue']!,
      methodConnectors: {
        'listQueues': _is.MethodConnector(
          name: 'listQueues',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _iu1irfsk.QueueEndpoint)
                  .listQueues(session),
        ),
        'createQueue': _is.MethodConnector(
          name: 'createQueue',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'slaFirstResponseMinutes': _is.ParameterDescription(
              name: 'slaFirstResponseMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'slaResolutionMinutes': _is.ParameterDescription(
              name: 'slaResolutionMinutes',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['queue'] as _iu1irfsk.QueueEndpoint).createQueue(
                    session,
                    authToken: params['authToken'],
                    name: params['name'],
                    description: params['description'],
                    slaFirstResponseMinutes: params['slaFirstResponseMinutes'],
                    slaResolutionMinutes: params['slaResolutionMinutes'],
                  ),
        ),
        'listCannedReplies': _is.MethodConnector(
          name: 'listCannedReplies',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _iu1irfsk.QueueEndpoint)
                  .listCannedReplies(
                    session,
                    authToken: params['authToken'],
                    search: params['search'],
                  ),
        ),
        'createCannedReply': _is.MethodConnector(
          name: 'createCannedReply',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'title': _is.ParameterDescription(
              name: 'title',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['queue'] as _iu1irfsk.QueueEndpoint)
                  .createCannedReply(
                    session,
                    authToken: params['authToken'],
                    title: params['title'],
                    category: params['category'],
                    body: params['body'],
                  ),
        ),
      },
    );
    connectors['ticket'] = _is.EndpointConnector(
      name: 'ticket',
      endpoint: endpoints['ticket']!,
      methodConnectors: {
        'listTickets': _is.MethodConnector(
          name: 'listTickets',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'search': _is.ParameterDescription(
              name: 'search',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'statusFilter': _is.ParameterDescription(
              name: 'statusFilter',
              type: _is.getType<_icn48kyf.TicketStatus?>(),
              nullable: true,
            ),
            'priorityFilter': _is.ParameterDescription(
              name: 'priorityFilter',
              type: _is.getType<_ixgz6asg.TicketPriority?>(),
              nullable: true,
            ),
            'queueId': _is.ParameterDescription(
              name: 'queueId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ticket'] as _isjz18to.TicketEndpoint).listTickets(
                    session,
                    authToken: params['authToken'],
                    search: params['search'],
                    statusFilter: params['statusFilter'],
                    priorityFilter: params['priorityFilter'],
                    queueId: params['queueId'],
                  ),
        ),
        'getTicketDetail': _is.MethodConnector(
          name: 'getTicketDetail',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ticket'] as _isjz18to.TicketEndpoint)
                  .getTicketDetail(
                    session,
                    authToken: params['authToken'],
                    ticketId: params['ticketId'],
                  ),
        ),
        'createTicket': _is.MethodConnector(
          name: 'createTicket',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'subject': _is.ParameterDescription(
              name: 'subject',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'priority': _is.ParameterDescription(
              name: 'priority',
              type: _is.getType<_ixgz6asg.TicketPriority>(),
              nullable: false,
            ),
            'queueId': _is.ParameterDescription(
              name: 'queueId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'tags': _is.ParameterDescription(
              name: 'tags',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ticket'] as _isjz18to.TicketEndpoint)
                  .createTicket(
                    session,
                    authToken: params['authToken'],
                    subject: params['subject'],
                    description: params['description'],
                    priority: params['priority'],
                    queueId: params['queueId'],
                    tags: params['tags'],
                  ),
        ),
        'addReply': _is.MethodConnector(
          name: 'addReply',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'body': _is.ParameterDescription(
              name: 'body',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isInternal': _is.ParameterDescription(
              name: 'isInternal',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ticket'] as _isjz18to.TicketEndpoint).addReply(
                    session,
                    authToken: params['authToken'],
                    ticketId: params['ticketId'],
                    body: params['body'],
                    isInternal: params['isInternal'],
                  ),
        ),
        'assignAgent': _is.MethodConnector(
          name: 'assignAgent',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'agentId': _is.ParameterDescription(
              name: 'agentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['ticket'] as _isjz18to.TicketEndpoint).assignAgent(
                    session,
                    authToken: params['authToken'],
                    ticketId: params['ticketId'],
                    agentId: params['agentId'],
                  ),
        ),
        'updateStatus': _is.MethodConnector(
          name: 'updateStatus',
          params: {
            'authToken': _is.ParameterDescription(
              name: 'authToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'ticketId': _is.ParameterDescription(
              name: 'ticketId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'nextStatus': _is.ParameterDescription(
              name: 'nextStatus',
              type: _is.getType<_icn48kyf.TicketStatus>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['ticket'] as _isjz18to.TicketEndpoint)
                  .updateStatus(
                    session,
                    authToken: params['authToken'],
                    ticketId: params['ticketId'],
                    nextStatus: params['nextStatus'],
                  ),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}
