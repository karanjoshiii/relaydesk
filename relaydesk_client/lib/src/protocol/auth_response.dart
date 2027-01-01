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
import 'package:relaydesk_client/src/protocol/protocol.dart' as _idvqitpb;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'user_profile.dart' as _ir2mn8w1;

abstract class AuthResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuthResponse._({
    required this.user,
    required this.token,
    required this.expiresAt,
  });

  factory AuthResponse({
    required _ir2mn8w1.UserProfile user,
    required String token,
    required DateTime expiresAt,
  }) = _AuthResponseImpl;

  factory AuthResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuthResponse(
      user: _idvqitpb.Protocol().deserialize<_ir2mn8w1.UserProfile>(
        jsonSerialization['user'],
      ),
      token: jsonSerialization['token'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  _ir2mn8w1.UserProfile user;

  String token;

  DateTime expiresAt;

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuthResponse copyWith({
    _ir2mn8w1.UserProfile? user,
    String? token,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuthResponse',
      'user': user.toJson(),
      'token': token,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuthResponse',
      'user': user.toJsonForProtocol(),
      'token': token,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AuthResponseImpl extends AuthResponse {
  _AuthResponseImpl({
    required _ir2mn8w1.UserProfile user,
    required String token,
    required DateTime expiresAt,
  }) : super._(
         user: user,
         token: token,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [AuthResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuthResponse copyWith({
    _ir2mn8w1.UserProfile? user,
    String? token,
    DateTime? expiresAt,
  }) {
    return AuthResponse(
      user: user ?? this.user.copyWith(),
      token: token ?? this.token,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
