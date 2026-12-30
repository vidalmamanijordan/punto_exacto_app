import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_colors.dart';
import 'campus_plan_painter.dart';
import 'punto_icons.dart';
import 'punto_text.dart';

/// Bloque azul del inicio: alto fijo de 324 más la barra de estado.
class HomeHero extends StatelessWidget {
  const HomeHero({super.key, required this.campus, this.account});

  /// Selector de campus con `CampusLabel(onDark: true)` como aspecto.
  final Widget campus;

  /// En tablet es null: el avatar está en el riel lateral.
  final Widget? account;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 600;
          return ClipRRect(
            borderRadius: wide
                ? BorderRadius.zero
                : const BorderRadius.vertical(bottom: Radius.circular(32)),
            child: Container(
              width: double.infinity,
              height: (wide ? 396 : 324) + top,
              color: AppColors.navy,
              child: Stack(
                children: [
                  const Positioned.fill(
                    child: ExcludeSemantics(
                      child: CustomPaint(painter: CampusPlanPainter()),
                    ),
                  ),
                  Padding(
                    padding: wide
                        ? EdgeInsets.fromLTRB(48, top + 24, 48, 0)
                        : EdgeInsets.fromLTRB(24, top, 12, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 48,
                          child: Row(
                            children: [
                              Expanded(
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: campus,
                                ),
                              ),
                              ?account,
                            ],
                          ),
                        ),
                        SizedBox(height: wide ? 56 : 18),
                        Text(
                          '¿A dónde quieres\nllegar?',
                          textScaler: MediaQuery.textScalerOf(context)
                              .clamp(maxScaleFactor: 1.1),
                          style: puntoText(
                            wide ? 52 : 32,
                            wide ? 56 : 36,
                            weight: FontWeight.w700,
                            color: Colors.white,
                            spacing: wide ? -1 : -0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class HomeSuggestion {
  const HomeSuggestion({
    required this.icon,
    required this.label,
    required this.message,
  });

  final IconData icon;

  /// Texto visible.
  final String label;

  /// Mensaje que se envía al asistente.
  final String message;

  static const defaults = [
    HomeSuggestion(
      icon: PuntoIcons.pin,
      label: 'Residencia de señoritas',
      message: 'Residencia de señoritas',
    ),
    HomeSuggestion(
      icon: PuntoIcons.book,
      label: '¿Cómo ingreso a B\u2011Learning?',
      message: '¿Cómo ingreso a B-Learning?',
    ),
    HomeSuggestion(
      icon: PuntoIcons.lock,
      label: 'Olvidé mi contraseña',
      message: 'Olvidé mi contraseña de B-Learning',
    ),
  ];
}

/// "Prueba con" y la tarjeta de sugerencias. En tablet, tres tarjetas en fila.
class HomeSuggestions extends StatelessWidget {
  const HomeSuggestions({
    super.key,
    required this.onSelected,
    this.items = HomeSuggestion.defaults,
  });

  final ValueChanged<String> onSelected;
  final List<HomeSuggestion> items;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 840;
        final title = Text(
          'Prueba con',
          style: puntoText(
            wide ? 17 : 15,
            wide ? 22 : 20,
            weight: FontWeight.w600,
            color: AppColors.muted,
          ),
        );

        if (wide) {
          return Padding(
            padding: const EdgeInsets.fromLTRB(48, 32, 48, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                title,
                const SizedBox(height: 14),
                Row(
                  children: [
                    for (final (index, item) in items.indexed) ...[
                      if (index > 0) const SizedBox(width: 16),
                      Expanded(
                        child: _card([
                          _row(item, height: 72, divider: false),
                        ]),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(padding: const EdgeInsets.only(left: 4), child: title),
              const SizedBox(height: 8),
              _card([
                for (final (index, item) in items.indexed)
                  _row(item, height: 54, divider: index < items.length - 1),
              ]),
            ],
          ),
        );
      },
    );
  }

  Widget _card(List<Widget> children) {
    return Material(
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.line),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: children),
    );
  }

  Widget _row(
    HomeSuggestion item, {
    required double height,
    required bool divider,
  }) {
    return InkWell(
      onTap: () => onSelected(item.message),
      child: Container(
        constraints: BoxConstraints(minHeight: height),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: divider
              ? const Border(bottom: BorderSide(color: Color(0xFFE8EDF5)))
              : null,
        ),
        child: Row(
          children: [
            Icon(item.icon, size: 22, color: AppColors.blue),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                item.label,
                style: puntoText(16, 20, weight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
