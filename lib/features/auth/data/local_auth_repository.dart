import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../domain/auth_user.dart';

class AuthException implements Exception {
  AuthException(this.message);
  final String message;

  @override
  String toString() => message;
}

class LocalAuthRepository {
  LocalAuthRepository(this._box);

  static const String boxName = 'muse_auth_box';
  static const String _usersKey = 'users_map';
  static const String _activeEmailKey = 'active_email';

  final Box<dynamic> _box;

  String _hashPassword(String email, String password) {
    final normalizedEmail = email.trim().toLowerCase();
    final bytes = utf8.encode('muse_connect_salt::$normalizedEmail::$password');
    return sha256.convert(bytes).toString();
  }

  Map<String, Map<String, dynamic>> _readUsers() {
    final raw = _box.get(_usersKey);
    if (raw is Map) {
      return raw.map(
        (key, value) => MapEntry(
          key.toString(),
          Map<String, dynamic>.from(value as Map),
        ),
      );
    }
    return {};
  }

  AuthUser? getActiveUser() {
    final activeEmail = _box.get(_activeEmailKey) as String?;
    if (activeEmail == null || activeEmail.isEmpty) return null;

    final users = _readUsers();
    final record = users[activeEmail];
    if (record == null) return null;

    return AuthUser.fromMap(record);
  }

  Future<AuthUser> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final cleanName = name.trim();
    final cleanEmail = email.trim().toLowerCase();

    if (cleanName.isEmpty) {
      throw AuthException('Please enter your name.');
    }
    if (!cleanEmail.contains('@') || !cleanEmail.contains('.')) {
      throw AuthException('Please enter a valid email address.');
    }
    if (password.length < 6) {
      throw AuthException('Password must be at least 6 characters.');
    }

    final users = _readUsers();
    if (users.containsKey(cleanEmail)) {
      throw AuthException('An account with this email already exists.');
    }

    final passwordHash = _hashPassword(cleanEmail, password);
    users[cleanEmail] = {
      'name': cleanName,
      'email': cleanEmail,
      'passwordHash': passwordHash,
    };

    await _box.put(_usersKey, users);
    await _box.put(_activeEmailKey, cleanEmail);

    return AuthUser(name: cleanName, email: cleanEmail);
  }

  Future<AuthUser> login({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final users = _readUsers();
    final record = users[cleanEmail];

    if (record == null) {
      throw AuthException('No account found for this email.');
    }

    final expectedHash = record['passwordHash'] as String?;
    final actualHash = _hashPassword(cleanEmail, password);

    if (expectedHash != actualHash) {
      throw AuthException('Incorrect password. Please try again.');
    }

    await _box.put(_activeEmailKey, cleanEmail);
    return AuthUser.fromMap(record);
  }

  Future<void> logout() async {
    await _box.delete(_activeEmailKey);
  }
}
