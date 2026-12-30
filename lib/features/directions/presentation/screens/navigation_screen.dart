import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/punto/punto_icons.dart';
import '../../../../core/widgets/punto/route.dart';
import '../providers/navigation_notifier.dart';
import '../providers/navigation_state.dart';
import '../utils/route_utils.dart' show RouteProgress, progressOnRoute;
import '../widgets/navigation_steps_panel.dart';
import '../widgets/user_location_marker.dart';
import '../../../ratings/presentation/widgets/rating_dialog.dart';

const double _kNavZoom = 18.0;

class NavigationScreen extends ConsumerStatefulWidget {
  final int placeId;
  final String placeName;

  const NavigationScreen({
    super.key,
    required this.placeId,
    required this.placeName,
  });

  @override
  ConsumerState<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends ConsumerState<NavigationScreen> {
  final MapController _mapController = MapController();
  bool _hasCenteredOnce = false;
  bool _followBearing = true;
  double _rotationOffset = 0.0;
  LatLng? _lastPosition;

  // Progreso del recorrido (solo capa de presentación).
  double _progressMeters = 0;
  RouteProgress? _lastProgress;
  final ValueNotifier<double> _bearingNotifier = ValueNotifier(0.0);
  final ValueNotifier<double> _sheetSize = ValueNotifier(0.22);
  final DraggableScrollableController _sheetController =
      DraggableScrollableController();
  Timer? _sheetSettleTimer;
  Timer? _gestureResumeTimer;
  StreamSubscription<CompassEvent>? _compassSub;

  @override
  void initState() {
    super.initState();

    _sheetController.addListener(_onSheetChanged);

    _compassSub = FlutterCompass.events?.listen((event) {
      if (event.heading == null || !mounted) return;
      _bearingNotifier.value = event.heading!;
      if (_followBearing) {
        _mapController.rotate(-event.heading! + _rotationOffset);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref
          .read(navigationNotifierProvider.notifier)
          .startNavigation(placeId: widget.placeId);
    });
  }

  void _onSheetChanged() {
    if (_sheetController.isAttached) {
      _sheetSize.value = _sheetController.size;
    }
    _sheetSettleTimer?.cancel();
    _sheetSettleTimer = Timer(const Duration(milliseconds: 350), () {
      _resumeCompass();
    });
  }

  @override
  void dispose() {
    _sheetSettleTimer?.cancel();
    _gestureResumeTimer?.cancel();
    _sheetController.removeListener(_onSheetChanged);
    _sheetController.dispose();
    _compassSub?.cancel();
    _bearingNotifier.dispose();
    _sheetSize.dispose();
    ref.read(navigationNotifierProvider.notifier).stopNavigation();
    super.dispose();
  }

  void _toggleFollow(LatLng currentPosition) {
    _rotationOffset = 0.0;
    setState(() => _followBearing = true);
    _mapController.move(currentPosition, _kNavZoom);
    _mapController.rotate(-_bearingNotifier.value);
  }

  void _resumeCompass() {
    if (!mounted) return;
    _rotationOffset =
        _mapController.camera.rotation - (-_bearingNotifier.value);
    setState(() => _followBearing = true);
    _mapController.rotate(-_bearingNotifier.value + _rotationOffset);
  }

  void _toggleNorth() {
    if (_followBearing) {
      _rotationOffset = 0.0;
      setState(() => _followBearing = false);
      _mapController.rotate(0);
    } else {
      _rotationOffset = 0.0;
      setState(() => _followBearing = true);
      _mapController.rotate(-_bearingNotifier.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final navState = ref.watch(navigationNotifierProvider);

    ref.listen(navigationNotifierProvider, (previous, next) {
      if (next.currentPosition == null) return;

      if (!_hasCenteredOnce && next.route != null) {
        _hasCenteredOnce = true;
        setState(() => _lastPosition = next.currentPosition);
        _mapController.move(next.currentPosition!, _kNavZoom);
      } else if (next.currentPosition != previous?.currentPosition) {
        setState(() {
          _lastPosition = previous?.currentPosition ?? next.currentPosition;
        });
        _mapController.move(next.currentPosition!, _mapController.camera.zoom);
      }

      if (next.status == NavigationStatus.arrived &&
          previous?.status != NavigationStatus.arrived) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('¡Has llegado a ${widget.placeName}!')),
        );
        Future.delayed(const Duration(milliseconds: 800), () {
          if (!context.mounted) return;
          showRatingDialog(
            context: context,
            ref: ref,
            placeId: next.route!.place.id,
            placeName: widget.placeName,
          );
        });
      }

      if (next.status == NavigationStatus.error &&
          next.errorMessage != null &&
          next.errorMessage != previous?.errorMessage) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(next.errorMessage!)));
      }

      // Reinicia el progreso si llegó una ruta nueva.
      if (next.route != previous?.route) {
        _progressMeters = 0;
        _lastProgress = null;
      }

      // Actualiza el progreso cuando la posición cambia.
      if (next.currentPosition != null &&
          next.currentPosition != previous?.currentPosition &&
          next.route != null) {
        final pts = next.route!.waypoints
            .map(
              (w) => LatLng(
                double.parse(w.latitude),
                double.parse(w.longitude),
              ),
            )
            .toList();
        final p = progressOnRoute(
          user: next.currentPosition!,
          route: pts,
          previousMeters: _progressMeters,
        );
        if (p != null && p.connectorMeters <= 30) {
          setState(() {
            _lastProgress = p;
            _progressMeters = p.passedMeters;
          });
        }
      }
    });

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        body: switch (navState.status) {
          NavigationStatus.idle ||
          NavigationStatus.loadingRoute =>
            _LoadingView(onBack: () => Navigator.of(context).pop()),
          NavigationStatus.error => _ErrorViewFull(
            message: navState.errorMessage ?? 'Ocurrió un error inesperado.',
            onRetry: () => ref
                .read(navigationNotifierProvider.notifier)
                .startNavigation(placeId: widget.placeId),
            onBack: () => Navigator.of(context).pop(),
          ),
          NavigationStatus.navigating ||
          NavigationStatus.arrived =>
            _buildMap(navState),
        },
      ),
    );
  }

  Widget _buildMap(NavigationState navState) {
    final route = navState.route!;
    final currentPosition = navState.currentPosition!;
    final statusBarHeight = MediaQuery.paddingOf(context).top;

    final routePoints = route.waypoints
        .map((w) => LatLng(double.parse(w.latitude), double.parse(w.longitude)))
        .toList();

    // Fallback: coordenada del lugar si la ruta no tiene waypoints.
    final destination = routePoints.isNotEmpty
        ? routePoints.last
        : LatLng(
            double.parse(route.place.latitude ?? '0'),
            double.parse(route.place.longitude ?? '0'),
          );

    final animFrom = _lastPosition ?? currentPosition;

    // Matriz de color que suaviza el mapa (desatura levemente) sin
    // alterar la ruta ni los marcadores que van en capas separadas.
    const mapColorMatrix = <double>[
      0.488, 0.465, 0.047, 0, 0,
      0.138, 0.815, 0.047, 0, 0,
      0.138, 0.465, 0.397, 0, 0,
      0,     0,     0,     1, 0,
    ];

    return Stack(
      children: [
        // ── Mapa ───────────────────────────────────────────────────────────
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: currentPosition,
            initialZoom: _kNavZoom,
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.all,
              enableMultiFingerGestureRace: true,
              rotationThreshold: 5.0,
              pinchZoomThreshold: 0.2,
              pinchMoveThreshold: 20.0,
            ),
            onTap: (tapPos, latLng) {},
            onMapEvent: (event) {
              final src = event.source;
              if (src == MapEventSource.multiFingerGestureStart ||
                  src == MapEventSource.onMultiFinger) {
                if (_followBearing) setState(() => _followBearing = false);
                _gestureResumeTimer?.cancel();
                _gestureResumeTimer = Timer(
                  const Duration(milliseconds: 300),
                  _resumeCompass,
                );
              }
            },
          ),
          children: [
            // 1. Tiles con filtro de color.
            ColorFiltered(
              colorFilter: const ColorFilter.matrix(mapColorMatrix),
              child: TileLayer(
                urlTemplate:
                    'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.upeu.puntoexacto.punto_exacto_app',
              ),
            ),

            // 2-5. Todas las capas dinámicas comparten la misma posición
            //       animada, garantizando que los extremos de la línea
            //       punteada y el marcador del usuario coincidan.
            TweenAnimationBuilder<LatLng>(
              key: ValueKey(
                '${currentPosition.latitude}_${currentPosition.longitude}',
              ),
              tween: LatLngTween(begin: animFrom, end: currentPosition),
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeInOut,
              builder: (context, animatedPos, _) {
                final progress = _lastProgress;

                // Ruta a dibujar: remaining si hay progreso, completa si no.
                final visibleRoute =
                    (progress != null && progress.remaining.length >= 2)
                        ? progress.remaining
                        : (routePoints.length >= 2 ? routePoints : null);

                // Muestra conector (punteada + círculo) solo entre 4 y 150 m.
                // `connectorProgress` es no-nulo cuando showConnector es true.
                final connectorProgress = (progress != null &&
                        progress.connectorMeters >= 4 &&
                        progress.connectorMeters <= 150)
                    ? progress
                    : null;
                final showConnector = connectorProgress != null;

                return Stack(
                  children: [
                    // 2. Línea punteada: usuario → join.
                    if (showConnector)
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: [animatedPos, connectorProgress.join],
                            color: AppColors.blue,
                            strokeWidth: 7,
                            borderColor: Colors.white,
                            borderStrokeWidth: 1.5,
                            pattern: const StrokePattern.dotted(
                              spacingFactor: 1.6,
                            ),
                          ),
                        ],
                      ),

                    // 3. Ruta sólida (solo el tramo restante).
                    if (visibleRoute != null)
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: visibleRoute,
                            strokeWidth: 7,
                            color: AppColors.blue,
                            borderColor: Colors.white,
                            borderStrokeWidth: 2.5,
                            strokeCap: StrokeCap.round,
                            strokeJoin: StrokeJoin.round,
                          ),
                        ],
                      ),

                    // 4. Círculo blanco en join: marca el inicio del camino.
                    if (showConnector)
                      MarkerLayer(
                        markers: [
                          Marker(
                            point: connectorProgress.join,
                            width: 12,
                            height: 12,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                border: Border.all(
                                  color: AppColors.blue,
                                  width: 3,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                    // 5. Marcador del usuario.
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: animatedPos,
                          width: 30,
                          height: 30,
                          rotate: true,
                          child: const UserLocationMarker(),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),

            // 6. Pin de destino: siempre en el último punto de la ruta
            //    original, independientemente del progreso.
            MarkerLayer(
              markers: [
                Marker(
                  point: destination,
                  width: 46,
                  height: 58,
                  rotate: true,
                  alignment: Alignment.topCenter,
                  child: const DestinationPin(),
                ),
              ],
            ),
          ],
        ),

        // ── Degradado barra de estado ──────────────────────────────────────
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: statusBarHeight + 24,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withAlpha(230),
                    Colors.white.withAlpha(0),
                  ],
                ),
              ),
            ),
          ),
        ),

        // ── Banner llegada ─────────────────────────────────────────────────
        if (navState.status == NavigationStatus.arrived)
          const _ArrivedBanner(),

        // ── Botón volver ───────────────────────────────────────────────────
        Positioned(
          left: 16,
          top: statusBarHeight + 8,
          child: MapButton(
            icon: PuntoIcons.back,
            tooltip: 'Volver',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),

        // ── Botón brújula ──────────────────────────────────────────────────
        Positioned(
          right: 16,
          top: statusBarHeight + 8,
          child: ValueListenableBuilder<double>(
            valueListenable: _bearingNotifier,
            builder: (context, bearing, _) {
              return MapButton(
                icon: PuntoIcons.compass,
                tooltip: _followBearing ? 'Ver norte' : 'Heading-up',
                angle: _followBearing ? bearing * math.pi / 180 : 0.0,
                onPressed: _toggleNorth,
              );
            },
          ),
        ),

        // ── Atribución OSM ─────────────────────────────────────────────────
        ValueListenableBuilder<double>(
          valueListenable: _sheetSize,
          builder: (context, size, _) {
            final panelHeight = MediaQuery.sizeOf(context).height * size;
            return Positioned(
              right: 8,
              bottom: panelHeight + 4,
              child: const Text(
                '© OpenStreetMap contributors',
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.black54,
                  backgroundColor: Colors.white70,
                ),
              ),
            );
          },
        ),

        // ── Botón centrar ubicación (encima del panel) ─────────────────────
        ValueListenableBuilder<double>(
          valueListenable: _sheetSize,
          builder: (context, size, _) {
            final panelHeight = MediaQuery.sizeOf(context).height * size;
            return Positioned(
              right: 16,
              bottom: panelHeight + 16,
              child: MapButton(
                icon: PuntoIcons.locate,
                tooltip: 'Centrar en mi ubicación',
                onPressed: () => _toggleFollow(currentPosition),
              ),
            );
          },
        ),

        // ── Panel de pasos ─────────────────────────────────────────────────
        NavigationStepsPanel(
          route: route,
          status: navState.status,
          sheetController: _sheetController,
          passedMeters: _lastProgress?.passedMeters ?? 0,
          displayDistanceMeters: _lastProgress != null
              ? (_lastProgress!.remainingMeters +
                      _lastProgress!.connectorMeters)
                  .round()
              : route.distanceMeters.round(),
          displayMinutes: (_lastProgress != null && route.distanceMeters > 0)
              ? (route.durationMinutes *
                      (_lastProgress!.remainingMeters +
                          _lastProgress!.connectorMeters) /
                      route.distanceMeters)
                  .round()
              : route.durationMinutes.round(),
        ),
      ],
    );
  }
}

// ── Vistas auxiliares ────────────────────────────────────────────────────────

class _LoadingView extends StatelessWidget {
  const _LoadingView({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Center(child: CircularProgressIndicator()),
        Positioned(
          left: 8,
          top: MediaQuery.paddingOf(context).top,
          child: BackButton(onPressed: onBack),
        ),
      ],
    );
  }
}

class _ErrorViewFull extends StatelessWidget {
  const _ErrorViewFull({
    required this.message,
    required this.onRetry,
    required this.onBack,
  });

  final String message;
  final VoidCallback onRetry;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 48,
                  color: AppColors.muted,
                ),
                const SizedBox(height: 12),
                Text(message, textAlign: TextAlign.center),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: onRetry,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 8,
          top: MediaQuery.paddingOf(context).top,
          child: BackButton(onPressed: onBack),
        ),
      ],
    );
  }
}

class _ArrivedBanner extends StatelessWidget {
  const _ArrivedBanner();

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.paddingOf(context).top + 72,
      left: 16,
      right: 16,
      child: Material(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(16),
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            children: [
              Icon(Icons.check_circle_outline, color: AppColors.gold, size: 22),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  '¡Has llegado a tu destino!',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
