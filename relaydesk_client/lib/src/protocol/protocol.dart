/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:relaydesk_client/src/protocol/canned_reply.dart' as _izn2fiez;
import 'package:relaydesk_client/src/protocol/queue_overview.dart' as _ixk406u1;
import 'package:relaydesk_client/src/protocol/support_ticket.dart' as _it09x7ib;
import 'package:relaydesk_client/src/protocol/user_profile.dart' as _iad66922;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'app_user.dart' as _i2j2xfrn;
import 'auth_response.dart' as _iuyz7l8a;
import 'auth_session_token.dart' as _iabih42h;
import 'canned_reply.dart' as _i231t8of;
import 'desk_stream_update.dart' as _ijxrpa92;
import 'desk_summary.dart' as _ip6mi6ty;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'queue_overview.dart' as _iq973qdg;
import 'relaydesk_exception.dart' as _idpf8cn4;
import 'support_queue.dart' as _imzgh198;
import 'support_ticket.dart' as _ijg9ra8u;
import 'ticket_detail.dart' as _ie49657f;
import 'ticket_message.dart' as _irbyih9s;
import 'ticket_priority.dart' as _ir8sepa9;
import 'ticket_status.dart' as _i6gr5kxf;
import 'user_profile.dart' as _ir2mn8w1;
export 'app_user.dart';
export 'auth_response.dart';
export 'auth_session_token.dart';
export 'canned_reply.dart';
export 'desk_stream_update.dart';
export 'desk_summary.dart';
export 'greetings/greeting.dart';
export 'queue_overview.dart';
export 'relaydesk_exception.dart';
export 'support_queue.dart';
export 'support_ticket.dart';
export 'ticket_detail.dart';
export 'ticket_message.dart';
export 'ticket_priority.dart';
export 'ticket_status.dart';
export 'user_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i2j2xfrn.AppUser>,
          _isc.getType<_iuyz7l8a.AuthResponse>,
          _isc.getType<_iabih42h.AuthSessionToken>,
          _isc.getType<_i231t8of.CannedReply>,
          _isc.getType<_ijxrpa92.DeskStreamUpdate>,
          _isc.getType<_ip6mi6ty.DeskSummary>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_iq973qdg.QueueOverview>,
          _isc.getType<_idpf8cn4.RelaydeskException>,
          _isc.getType<_imzgh198.SupportQueue>,
          _isc.getType<_ijg9ra8u.SupportTicket>,
          _isc.getType<_ie49657f.TicketDetail>,
          _isc.getType<_irbyih9s.TicketMessage>,
          _isc.getType<_ir8sepa9.TicketPriority>,
          _isc.getType<_i6gr5kxf.TicketStatus>,
          _isc.getType<_ir2mn8w1.UserProfile>,
          _isc.getType<_i2j2xfrn.AppUser?>,
          _isc.getType<_iuyz7l8a.AuthResponse?>,
          _isc.getType<_iabih42h.AuthSessionToken?>,
          _isc.getType<_i231t8of.CannedReply?>,
          _isc.getType<_ijxrpa92.DeskStreamUpdate?>,
          _isc.getType<_ip6mi6ty.DeskSummary?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_iq973qdg.QueueOverview?>,
          _isc.getType<_idpf8cn4.RelaydeskException?>,
          _isc.getType<_imzgh198.SupportQueue?>,
          _isc.getType<_ijg9ra8u.SupportTicket?>,
          _isc.getType<_ie49657f.TicketDetail?>,
          _isc.getType<_irbyih9s.TicketMessage?>,
          _isc.getType<_ir8sepa9.TicketPriority?>,
          _isc.getType<_i6gr5kxf.TicketStatus?>,
          _isc.getType<_ir2mn8w1.UserProfile?>,
          _isc.getType<List<_irbyih9s.TicketMessage>>,
          _isc.getType<List<_iad66922.UserProfile>>,
          _isc.getType<List<_ixk406u1.QueueOverview>>,
          _isc.getType<List<_izn2fiez.CannedReply>>,
          _isc.getType<List<_it09x7ib.SupportTicket>>,
        ],
        modules: const [],
        classNames: const [
          'AppUser',
          'AuthResponse',
          'AuthSessionToken',
          'CannedReply',
          'DeskStreamUpdate',
          'DeskSummary',
          'Greeting',
          'QueueOverview',
          'RelaydeskException',
          'SupportQueue',
          'SupportTicket',
          'TicketDetail',
          'TicketMessage',
          'TicketPriority',
          'TicketStatus',
          'UserProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2j2xfrn.AppUser) {
      return _i2j2xfrn.AppUser.fromJson(data) as T;
    }
    if (t == _iuyz7l8a.AuthResponse) {
      return _iuyz7l8a.AuthResponse.fromJson(data) as T;
    }
    if (t == _iabih42h.AuthSessionToken) {
      return _iabih42h.AuthSessionToken.fromJson(data) as T;
    }
    if (t == _i231t8of.CannedReply) {
      return _i231t8of.CannedReply.fromJson(data) as T;
    }
    if (t == _ijxrpa92.DeskStreamUpdate) {
      return _ijxrpa92.DeskStreamUpdate.fromJson(data) as T;
    }
    if (t == _ip6mi6ty.DeskSummary) {
      return _ip6mi6ty.DeskSummary.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _iq973qdg.QueueOverview) {
      return _iq973qdg.QueueOverview.fromJson(data) as T;
    }
    if (t == _idpf8cn4.RelaydeskException) {
      return _idpf8cn4.RelaydeskException.fromJson(data) as T;
    }
    if (t == _imzgh198.SupportQueue) {
      return _imzgh198.SupportQueue.fromJson(data) as T;
    }
    if (t == _ijg9ra8u.SupportTicket) {
      return _ijg9ra8u.SupportTicket.fromJson(data) as T;
    }
    if (t == _ie49657f.TicketDetail) {
      return _ie49657f.TicketDetail.fromJson(data) as T;
    }
    if (t == _irbyih9s.TicketMessage) {
      return _irbyih9s.TicketMessage.fromJson(data) as T;
    }
    if (t == _ir8sepa9.TicketPriority) {
      return _ir8sepa9.TicketPriority.fromJson(data) as T;
    }
    if (t == _i6gr5kxf.TicketStatus) {
      return _i6gr5kxf.TicketStatus.fromJson(data) as T;
    }
    if (t == _ir2mn8w1.UserProfile) {
      return _ir2mn8w1.UserProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iuyz7l8a.AuthResponse?>()) {
      return (data != null ? _iuyz7l8a.AuthResponse.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iabih42h.AuthSessionToken?>()) {
      return (data != null ? _iabih42h.AuthSessionToken.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i231t8of.CannedReply?>()) {
      return (data != null ? _i231t8of.CannedReply.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijxrpa92.DeskStreamUpdate?>()) {
      return (data != null ? _ijxrpa92.DeskStreamUpdate.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ip6mi6ty.DeskSummary?>()) {
      return (data != null ? _ip6mi6ty.DeskSummary.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iq973qdg.QueueOverview?>()) {
      return (data != null ? _iq973qdg.QueueOverview.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idpf8cn4.RelaydeskException?>()) {
      return (data != null ? _idpf8cn4.RelaydeskException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_imzgh198.SupportQueue?>()) {
      return (data != null ? _imzgh198.SupportQueue.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijg9ra8u.SupportTicket?>()) {
      return (data != null ? _ijg9ra8u.SupportTicket.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie49657f.TicketDetail?>()) {
      return (data != null ? _ie49657f.TicketDetail.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_irbyih9s.TicketMessage?>()) {
      return (data != null ? _irbyih9s.TicketMessage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ir8sepa9.TicketPriority?>()) {
      return (data != null ? _ir8sepa9.TicketPriority.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i6gr5kxf.TicketStatus?>()) {
      return (data != null ? _i6gr5kxf.TicketStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ir2mn8w1.UserProfile?>()) {
      return (data != null ? _ir2mn8w1.UserProfile.fromJson(data) : null) as T;
    }
    if (t == List<_irbyih9s.TicketMessage>) {
      return (data as List)
              .map((e) => deserialize<_irbyih9s.TicketMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_iad66922.UserProfile>) {
      return (data as List)
              .map((e) => deserialize<_iad66922.UserProfile>(e))
              .toList()
          as T;
    }
    if (t == List<_ixk406u1.QueueOverview>) {
      return (data as List)
              .map((e) => deserialize<_ixk406u1.QueueOverview>(e))
              .toList()
          as T;
    }
    if (t == List<_izn2fiez.CannedReply>) {
      return (data as List)
              .map((e) => deserialize<_izn2fiez.CannedReply>(e))
              .toList()
          as T;
    }
    if (t == List<_it09x7ib.SupportTicket>) {
      return (data as List)
              .map((e) => deserialize<_it09x7ib.SupportTicket>(e))
              .toList()
          as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2j2xfrn.AppUser => 'AppUser',
      _iuyz7l8a.AuthResponse => 'AuthResponse',
      _iabih42h.AuthSessionToken => 'AuthSessionToken',
      _i231t8of.CannedReply => 'CannedReply',
      _ijxrpa92.DeskStreamUpdate => 'DeskStreamUpdate',
      _ip6mi6ty.DeskSummary => 'DeskSummary',
      _izw8z7ou.Greeting => 'Greeting',
      _iq973qdg.QueueOverview => 'QueueOverview',
      _idpf8cn4.RelaydeskException => 'RelaydeskException',
      _imzgh198.SupportQueue => 'SupportQueue',
      _ijg9ra8u.SupportTicket => 'SupportTicket',
      _ie49657f.TicketDetail => 'TicketDetail',
      _irbyih9s.TicketMessage => 'TicketMessage',
      _ir8sepa9.TicketPriority => 'TicketPriority',
      _i6gr5kxf.TicketStatus => 'TicketStatus',
      _ir2mn8w1.UserProfile => 'UserProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('relaydesk.', '');
    }

    switch (data) {
      case _i2j2xfrn.AppUser():
        return 'AppUser';
      case _iuyz7l8a.AuthResponse():
        return 'AuthResponse';
      case _iabih42h.AuthSessionToken():
        return 'AuthSessionToken';
      case _i231t8of.CannedReply():
        return 'CannedReply';
      case _ijxrpa92.DeskStreamUpdate():
        return 'DeskStreamUpdate';
      case _ip6mi6ty.DeskSummary():
        return 'DeskSummary';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _iq973qdg.QueueOverview():
        return 'QueueOverview';
      case _idpf8cn4.RelaydeskException():
        return 'RelaydeskException';
      case _imzgh198.SupportQueue():
        return 'SupportQueue';
      case _ijg9ra8u.SupportTicket():
        return 'SupportTicket';
      case _ie49657f.TicketDetail():
        return 'TicketDetail';
      case _irbyih9s.TicketMessage():
        return 'TicketMessage';
      case _ir8sepa9.TicketPriority():
        return 'TicketPriority';
      case _i6gr5kxf.TicketStatus():
        return 'TicketStatus';
      case _ir2mn8w1.UserProfile():
        return 'UserProfile';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i2j2xfrn.AppUser>(data['data']);
    }
    if (dataClassName == 'AuthResponse') {
      return deserialize<_iuyz7l8a.AuthResponse>(data['data']);
    }
    if (dataClassName == 'AuthSessionToken') {
      return deserialize<_iabih42h.AuthSessionToken>(data['data']);
    }
    if (dataClassName == 'CannedReply') {
      return deserialize<_i231t8of.CannedReply>(data['data']);
    }
    if (dataClassName == 'DeskStreamUpdate') {
      return deserialize<_ijxrpa92.DeskStreamUpdate>(data['data']);
    }
    if (dataClassName == 'DeskSummary') {
      return deserialize<_ip6mi6ty.DeskSummary>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'QueueOverview') {
      return deserialize<_iq973qdg.QueueOverview>(data['data']);
    }
    if (dataClassName == 'RelaydeskException') {
      return deserialize<_idpf8cn4.RelaydeskException>(data['data']);
    }
    if (dataClassName == 'SupportQueue') {
      return deserialize<_imzgh198.SupportQueue>(data['data']);
    }
    if (dataClassName == 'SupportTicket') {
      return deserialize<_ijg9ra8u.SupportTicket>(data['data']);
    }
    if (dataClassName == 'TicketDetail') {
      return deserialize<_ie49657f.TicketDetail>(data['data']);
    }
    if (dataClassName == 'TicketMessage') {
      return deserialize<_irbyih9s.TicketMessage>(data['data']);
    }
    if (dataClassName == 'TicketPriority') {
      return deserialize<_ir8sepa9.TicketPriority>(data['data']);
    }
    if (dataClassName == 'TicketStatus') {
      return deserialize<_i6gr5kxf.TicketStatus>(data['data']);
    }
    if (dataClassName == 'UserProfile') {
      return deserialize<_ir2mn8w1.UserProfile>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'relaydesk';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
