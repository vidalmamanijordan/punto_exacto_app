import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../models/auth_member.dart';

class AuthMemberStorage {
  static const _key = 'auth_member';
  final FlutterSecureStorage _storage;

  AuthMemberStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  Future<AuthMember?> read() async {
    final raw = await _storage.read(key: _key);
    if (raw == null) return null;
    try {
      return AuthMember.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      await _storage.delete(key: _key);
      return null;
    }
  }

  Future<void> save(AuthMember member) =>
      _storage.write(key: _key, value: jsonEncode(member.toJson()));

  Future<void> clear() => _storage.delete(key: _key);
}
