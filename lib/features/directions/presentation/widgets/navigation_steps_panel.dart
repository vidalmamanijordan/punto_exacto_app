import 'package:flutter/material.dart';

import '../../../../../core/widgets/punto/lists.dart';
import '../../../../../core/widgets/punto/punto_icons.dart';
import '../../../../../core/widgets/punto/route.dart';
import '../../data/models/directions_response.dart';
import '../providers/navigation_state.dart';

class NavigationStepsPanel extends StatelessWidget {
  const NavigationStepsPanel({
    super.key,
    required this.route,
    required this.status,
    required this.sheetController,
    required this.passedMeters,
    required this.displayDistanceMeters,
    required this.displayMinutes,
  });

  final DirectionsData route;
  final NavigationStatus status;
  final DraggableScrollableController sheetController;

  /// Metros de ruta ya recorridos (proyección de presentación, no del backend).
  final double passedMeters;

  /// Distancia a mostrar: remainingMeters + connectorMeters, redondeada.
  final int displayDistanceMeters;

  /// Duración a mostrar: proporcional a la distancia restante.
  final int displayMinutes;

  @override
  Widget build(BuildContext context) {
    // ── Filtrado de pasos ────────────────────────────────────────────────────
    // Si ningún paso tiene distancia, se muestran todos sin filtrar
    // (el backend no envió distancias).
    final hasDistances = route.steps.any((s) => s.distance > 0);

    assert(
      hasDistances || route.steps.isEmpty,
      'NavigationStepsPanel: ningún paso tiene distancia → no se filtra ninguno',
    );

    // Acumula distancias para saber qué pasos ya fueron recorridos.
    // El paso de llegada nunca se oculta.
    final visibleSteps = <({int index, bool active})>[];
    var cumEnd = 0.0;
    var firstActiveSeen = false;

    for (var i = 0; i < route.steps.length; i++) {
      final isArrival = i == route.steps.length - 1;

      if (hasDistances) {
        cumEnd += route.steps[i].distance;
        // Ocultar si el paso terminó antes del punto actual y no es llegada.
        if (!isArrival && cumEnd <= passedMeters) continue;
      }

      final isActive = !firstActiveSeen;
      firstActiveSeen = true;
      visibleSteps.add((index: i, active: isActive));
    }

    return DraggableScrollableSheet(
      controller: sheetController,
      initialChildSize: 0.22,
      minChildSize: 0.12,
      maxChildSize: 0.6,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFFFFFFFF),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A0B2A5B),
                blurRadius: 24,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            children: [
              // ── Tirador fijo ───────────────────────────────────────────
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 10),
                child: Center(child: SheetHandle()),
              ),

              // ── Contenido scrollable ───────────────────────────────────
              Expanded(
                child: CustomScrollView(
                  controller: scrollController,
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          RouteSummary(
                            name: route.place.name,
                            distanceMeters: status == NavigationStatus.arrived
                                ? 0
                                : displayDistanceMeters,
                            minutes: status == NavigationStatus.arrived
                                ? 0
                                : displayMinutes,
                            photo: (route.place.image != null &&
                                    route.place.image!.isNotEmpty)
                                ? _PlacePhoto(imageUrl: route.place.image!)
                                : null,
                          ),
                          if (visibleSteps.isNotEmpty) ...[
                            const SizedBox(height: 18),
                            for (var j = 0; j < visibleSteps.length; j++) ...[
                              if (j > 0) const SizedBox(height: 14),
                              RouteStep(
                                icon: PuntoIcons.walk,
                                text: route
                                    .steps[visibleSteps[j].index].instruction,
                                distance: route.steps[visibleSteps[j].index]
                                            .distance >
                                        0
                                    ? '${route.steps[visibleSteps[j].index].distance.round()} m'
                                    : null,
                                active: visibleSteps[j].active,
                                isArrival: visibleSteps[j].index ==
                                    route.steps.length - 1,
                              ),
                            ],
                          ],
                          const SizedBox(height: 20),
                        ]),
                      ),
                    ),
                    if (route.place.image != null &&
                        route.place.image!.isNotEmpty)
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: SizedBox(
                              width: double.infinity,
                              height: 200,
                              child: _PlacePhoto(
                                imageUrl: route.place.image!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PlacePhoto extends StatelessWidget {
  const _PlacePhoto({required this.imageUrl, this.fit = BoxFit.cover});

  final String imageUrl;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      fit: fit,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return Container(
          color: const Color(0xFFDFE5EE),
          alignment: Alignment.center,
          child: const SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) => Container(
        color: const Color(0xFFDFE5EE),
      ),
    );
  }
}
