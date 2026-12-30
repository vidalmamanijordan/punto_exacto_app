import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:punto_exacto_app/features/directions/presentation/utils/route_utils.dart';

// Ruta horizontal de 3 tramos de ~100 m cada uno (0.0009° ≈ 100 m al ecuador).
final _route3 = [
  const LatLng(0, 0),
  const LatLng(0, 0.0009),
  const LatLng(0, 0.0018),
  const LatLng(0, 0.0027),
];

// Inicio del tramo 2 (index 2) ≈ 2 * 100.2 m ≈ 200.4 m desde el origen.
const _startSeg2 = 200.4;

void main() {
  group('progressOnRoute', () {
    test('usuario antes del inicio: join clampa al primer punto', () {
      // Ruta de un tramo. Usuario al oeste del inicio.
      final route = [const LatLng(0, 0), const LatLng(0, 0.001)];
      final r = progressOnRoute(user: const LatLng(0, -0.001), route: route);

      expect(r, isNotNull);
      // t se clampa a 0 → join en el primer punto de la ruta
      expect(r!.join.latitude, closeTo(0.0, 1e-5));
      expect(r.join.longitude, closeTo(0.0, 1e-5));
      // Toda la ruta queda visible
      expect(r.remaining.length, 2);
      expect(r.passedMeters, closeTo(0.0, 1.0));
    });

    test('usuario al costado del tercer tramo: tramos anteriores no aparecen',
        () {
      // Usuario 0.0004° al norte del punto medio del tramo 2 (lon ≈ 0.00225).
      const user = LatLng(0.0004, 0.00225);
      final r = progressOnRoute(
        user: user,
        route: _route3,
        previousMeters: _startSeg2,
      );

      expect(r, isNotNull);
      // join debe estar sobre el tramo 2 (lon entre 0.0018 y 0.0027)
      expect(r!.join.latitude, closeTo(0.0, 1e-4));
      expect(
        r.join.longitude,
        inInclusiveRange(0.0018, 0.0027),
        reason: 'join debe estar en el tramo 2, no en tramos anteriores',
      );
      // remaining solo contiene join + destino: tramos 0 y 1 ocultos
      expect(r.remaining.length, 2);
      // passedMeters supera el final del tramo 1
      expect(r.passedMeters, greaterThan(200.0));
    });

    test('avance hacia adelante incrementa passedMeters', () {
      final route = [
        const LatLng(0, 0),
        const LatLng(0, 0.001),
        const LatLng(0, 0.002),
      ];

      // Primera posición: al costado del tramo 0
      final p1 =
          progressOnRoute(user: const LatLng(0.0005, 0.0005), route: route);
      expect(p1, isNotNull);

      // Segunda posición: más adelante en el recorrido
      final p2 = progressOnRoute(
        user: const LatLng(0.0005, 0.0015),
        route: route,
        previousMeters: p1!.passedMeters,
      );
      expect(p2, isNotNull);
      expect(
        p2!.passedMeters,
        greaterThan(p1.passedMeters),
        reason: 'moverse hacia adelante debe aumentar passedMeters',
      );
    });

    test(
        'ruta en U: punto cercano a >100 m de distancia no produce salto '
        'al tramo de retorno', () {
      // U que sube hacia el este y vuelve hacia el oeste a ~100 m de altura.
      // Tramo 0: (0,0)→(0,0.0009)   este  ~100 m
      // Tramo 1: (0,0.0009)→(0.0009,0.0009) norte ~100 m
      // Tramo 2: (0.0009,0.0009)→(0.0009,0) oeste ~100 m
      final route = [
        const LatLng(0, 0),
        const LatLng(0, 0.0009),
        const LatLng(0.0009, 0.0009),
        const LatLng(0.0009, 0),
      ];

      // Usuario en el interior de la U, equidistante de tramo 0 y tramo 2.
      // Con previousMeters=0 y lookAhead=100 m, el tramo 2 (a ~200 m de
      // camino) debe quedar fuera de la ventana.
      const user = LatLng(0.0004, 0.0004);
      final r =
          progressOnRoute(user: user, route: route, previousMeters: 0);

      expect(r, isNotNull);
      // join debe estar sobre el tramo 0 (lat ≈ 0), NO sobre el tramo 2
      // (lat ≈ 0.0009).
      expect(
        r!.join.latitude,
        closeTo(0.0, 1e-4),
        reason:
            'con lookAhead=100 m, el algoritmo no debe saltar al tramo de retorno',
      );
    });
  });
}
