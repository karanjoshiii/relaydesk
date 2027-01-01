import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/relaydesk_service.dart';

/// Handles user registration, sign-in, session validation, and sign-out.
class AuthEndpoint extends Endpoint {
  /// Registers a new user account in PostgreSQL and returns an active session token.
  Future<AuthResponse> signUp(
    Session session, {
    required String fullName,
    required String email,
    required String password,
    String role = 'Customer',
  }) async {
    final trimmedName = fullName.trim();
    final normalizedEmail = email.trim().toLowerCase();
    final allowedRoles = {'Customer', 'Agent', 'Admin'};
    final resolvedRole =
        allowedRoles.contains(role.trim()) ? role.trim() : 'Customer';

    if (trimmedName.length < 2) {
      throw RelaydeskException(
        message: 'Full name must be at least 2 characters.',
        code: 'INVALID_NAME',
      );
    }
    if (!normalizedEmail.contains('@') || !normalizedEmail.contains('.')) {
      throw RelaydeskException(
        message: 'Enter a valid email address.',
        code: 'INVALID_EMAIL',
      );
    }
    if (password.length < 6) {
      throw RelaydeskException(
        message: 'Password must be at least 6 characters.',
        code: 'WEAK_PASSWORD',
      );
    }

    final existing = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );
    if (existing != null) {
      throw RelaydeskException(
        message: 'An account with this email already exists.',
        code: 'EMAIL_EXISTS',
      );
    }

    final now = DateTime.now().toUtc();
    final salt = RelaydeskService.generateRandomHex(16);
    final hash = RelaydeskService.hashPassword(password, salt);

    final user = await AppUser.db.insertRow(
      session,
      AppUser(
        fullName: trimmedName,
        email: normalizedEmail,
        passwordHash: hash,
        passwordSalt: salt,
        role: resolvedRole,
        createdAt: now,
      ),
    );

    final token = RelaydeskService.generateRandomHex(32);
    final expiresAt = now.add(const Duration(days: 7));
    await AuthSessionToken.db.insertRow(
      session,
      AuthSessionToken(
        userId: user.id!,
        token: token,
        expiresAt: expiresAt,
        createdAt: now,
      ),
    );

    return AuthResponse(
      user: RelaydeskService.toUserProfile(user),
      token: token,
      expiresAt: expiresAt,
    );
  }

  /// Authenticates an existing user by email and password.
  Future<AuthResponse> signIn(
    Session session, {
    required String email,
    required String password,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final user = await AppUser.db.findFirstRow(
      session,
      where: (t) => t.email.equals(normalizedEmail),
    );

    if (user == null) {
      throw RelaydeskException(
        message: 'Invalid email or password.',
        code: 'INVALID_CREDENTIALS',
      );
    }

    final expectedHash = RelaydeskService.hashPassword(
      password,
      user.passwordSalt,
    );
    if (expectedHash != user.passwordHash) {
      throw RelaydeskException(
        message: 'Invalid email or password.',
        code: 'INVALID_CREDENTIALS',
      );
    }

    final now = DateTime.now().toUtc();
    final token = RelaydeskService.generateRandomHex(32);
    final expiresAt = now.add(const Duration(days: 7));
    await AuthSessionToken.db.insertRow(
      session,
      AuthSessionToken(
        userId: user.id!,
        token: token,
        expiresAt: expiresAt,
        createdAt: now,
      ),
    );

    return AuthResponse(
      user: RelaydeskService.toUserProfile(user),
      token: token,
      expiresAt: expiresAt,
    );
  }

  /// Validates an active session token and returns the user profile.
  Future<UserProfile?> me(Session session, String token) async {
    return await RelaydeskService.findUserByToken(session, token);
  }

  /// Revokes an active session token.
  Future<bool> signOut(Session session, String token) async {
    final row = await AuthSessionToken.db.findFirstRow(
      session,
      where: (t) => t.token.equals(token),
    );
    if (row == null) return false;
    await AuthSessionToken.db.deleteRow(session, row);
    return true;
  }

  /// Lists Agents and Admins available for ticket assignment.
  Future<List<UserProfile>> listAgents(Session session) async {
    final users = await AppUser.db.find(
      session,
      where: (t) => t.role.equals('Agent') | t.role.equals('Admin'),
      orderBy: (t) => t.fullName,
    );
    return users.map(RelaydeskService.toUserProfile).toList();
  }
}
