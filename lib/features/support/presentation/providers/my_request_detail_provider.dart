import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/my_request.dart';
import 'support_providers.dart';

/// Detalle de una solicitud por su código. Se destruye al cerrar la pantalla,
/// así cada vez que se abre trae el historial actualizado.
final myRequestDetailProvider = FutureProvider.autoDispose
    .family<MyRequestDetail, String>((ref, code) {
      return ref.read(supportRepositoryProvider).getMyRequest(code);
    });
