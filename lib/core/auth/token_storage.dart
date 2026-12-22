import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Guarda el token de sesión (Sanctum) cifrado en el teléfono.
/// Lo mantiene también en memoria para no leer el disco en cada petición.
class TokenStorage {
  static const _tokenKey = 'auth_token';

  final FlutterSecureStorage _storage;

  String? _cached;
  bool _loaded = false;

  TokenStorage([FlutterSecureStorage? storage])
    : _storage = storage ?? const FlutterSecureStorage();

  /// Devuelve el token guardado, o null si no hay sesión.
  Future<String?> read() async {
    if (_loaded) return _cached;

    _cached = await _storage.read(key: _tokenKey);
    _loaded = true;

    return _cached;
  }

  Future<void> save(String token) async {
    await _storage.write(key: _tokenKey, value: token);

    _cached = token;
    _loaded = true;
  }

  Future<void> clear() async {
    await _storage.delete(key: _tokenKey);

    _cached = null;
    _loaded = true;
  }
}
