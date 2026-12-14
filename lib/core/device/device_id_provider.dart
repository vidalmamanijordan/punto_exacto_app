import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'device_id_service.dart';

final deviceIdServiceProvider = Provider<DeviceIdService>((ref) {
  return DeviceIdService();
});

/// Expone el device_id ya resuelto, para usarlo directamente
/// en cualquier pantalla sin repetir la lógica de carga.
final deviceIdProvider = FutureProvider<String>((ref) async {
  final service = ref.watch(deviceIdServiceProvider);
  return service.getDeviceId();
});
