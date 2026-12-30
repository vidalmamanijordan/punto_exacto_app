import 'dart:math' as math;

import 'package:latlong2/latlong.dart';

/// Resultado de la proyección del usuario sobre la ruta.
class RouteProgress {
  const RouteProgress({
    required this.join,
    required this.remaining,
    required this.passedMeters,
    required this.remainingMeters,
    required this.connectorMeters,
  });

  /// Punto de la ruta más cercano al usuario.
  final LatLng join;

  /// Tramo visible de la ruta: desde [join] hasta el destino.
  final List<LatLng> remaining;

  /// Metros desde el inicio de la ruta hasta [join] (tramo oculto).
  final double passedMeters;

  /// Metros desde [join] hasta el destino.
  final double remainingMeters;

  /// Metros del usuario hasta [join].
  final double connectorMeters;
}

/// Proyecta al [user] sobre la [route] dentro de una ventana
/// [previousMeters ± lookBack, previousMeters + lookAhead] para evitar
/// saltos cuando la ruta vuelve a pasar cerca.
///
/// Devuelve null si la ruta tiene menos de 2 puntos o si no hay ningún
/// segmento dentro de la ventana.
RouteProgress? progressOnRoute({
  required LatLng user,
  required List<LatLng> route,
  double previousMeters = 0,
  double lookBack = 15,
  double lookAhead = 100,
}) {
  if (route.length < 2) return null;

  const metersPerDegree = 111320.0;
  final k = math.cos(user.latitude * math.pi / 180);
  final from = math.max(0.0, previousMeters - lookBack);
  final to = previousMeters + lookAhead;

  var walked = 0.0;
  var passed = 0.0;
  var best = double.infinity;
  var index = 0;
  LatLng? join;

  for (var i = 0; i < route.length - 1; i++) {
    final ax = (route[i].longitude - user.longitude) * k * metersPerDegree;
    final ay = (route[i].latitude - user.latitude) * metersPerDegree;
    final dx =
        (route[i + 1].longitude - route[i].longitude) * k * metersPerDegree;
    final dy = (route[i + 1].latitude - route[i].latitude) * metersPerDegree;
    final length = math.sqrt(dx * dx + dy * dy);
    final start = walked;
    walked += length;
    if (length == 0 || walked < from || start > to) continue;

    final tMin = ((from - start) / length).clamp(0.0, 1.0).toDouble();
    final tMax = ((to - start) / length).clamp(0.0, 1.0).toDouble();
    final t = (-(ax * dx + ay * dy) / (length * length))
        .clamp(tMin, tMax)
        .toDouble();
    final x = ax + t * dx;
    final y = ay + t * dy;
    final distance = math.sqrt(x * x + y * y);

    if (distance < best) {
      best = distance;
      index = i;
      passed = start + t * length;
      join = LatLng(
        user.latitude + y / metersPerDegree,
        user.longitude + x / (k * metersPerDegree),
      );
    }
  }

  if (join == null) return null;
  return RouteProgress(
    join: join,
    remaining: [join, ...route.skip(index + 1)],
    passedMeters: passed,
    remainingMeters: walked - passed,
    connectorMeters: best,
  );
}
