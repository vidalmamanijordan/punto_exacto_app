import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Genera y persiste un identificador único de este dispositivo,
/// usado para asociar favoritos (y en el futuro, otras acciones)
/// sin requerir que el usuario inicie sesión.
class DeviceIdService {
  static const _storageKey = 'device_id';

  String? _cachedDeviceId;

  /// Devuelve el device_id existente, o genera uno nuevo la
  /// primera vez que se llama (y lo guarda para siempre).
  Future<String> getDeviceId() async {
    if (_cachedDeviceId != null) return _cachedDeviceId!;

    final prefs = await SharedPreferences.getInstance();

    final existing = prefs.getString(_storageKey);
    if (existing != null) {
      _cachedDeviceId = existing;
      return existing;
    }

    final newId = const Uuid().v4();
    await prefs.setString(_storageKey, newId);

    _cachedDeviceId = newId;
    return newId;
  }
}
