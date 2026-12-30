import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'brand.dart';
import 'chat.dart';
import 'punto_icons.dart';
import 'punto_text.dart';

/// Tarjeta de la pantalla Favoritos.
class FavoriteCard extends StatelessWidget {
  const FavoriteCard({
    super.key,
    required this.name,
    required this.detail,
    required this.onRemove,
    required this.onStart,
  });

  final String name;
  final String detail;
  final VoidCallback? onRemove;

  /// Null si hoy no existe esa acción en Favoritos: el botón no se muestra.
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const PlaceBadge(),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: puntoText(17, 23, weight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(detail, style: puntoText(14, 17, color: AppColors.muted)),
                  ],
                ),
              ),
              PlainIconButton(
                icon: PuntoIcons.heartFill,
                size: 24,
                tooltip: 'Quitar de favoritos',
                onPressed: onRemove,
              ),
            ],
          ),
          if (onStart != null) ...[
            const SizedBox(height: 14),
            PuntoButton(
              label: 'Iniciar recorrido',
              icon: PuntoIcons.walk,
              secondary: true,
              onPressed: onStart,
            ),
          ],
        ],
      ),
    );
  }
}

/// Grupo del historial: título opcional y filas dentro de una sola tarjeta.
class HistoryGroup extends StatelessWidget {
  const HistoryGroup({super.key, this.title, required this.rows});

  final String? title;
  final List<HistoryRow> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              title!,
              style: puntoText(
                15,
                18,
                weight: FontWeight.w600,
                color: AppColors.muted,
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Material(
          color: AppColors.surface,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.line),
          ),
          child: Column(
            children: [
              for (final (index, row) in rows.indexed) ...[
                if (index > 0)
                  const Divider(height: 1, thickness: 1, color: Color(0xFFE8EDF5)),
                row,
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class HistoryRow extends StatelessWidget {
  const HistoryRow({
    super.key,
    required this.query,
    required this.onTap,
    this.placeName,
  });

  final String query;

  /// Lugar encontrado; null muestra la lupa en vez del marcador.
  final String? placeName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final found = placeName != null && placeName!.trim().isNotEmpty;

    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 63),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              Icon(
                found ? PuntoIcons.pin : PuntoIcons.search,
                size: 22,
                color: found ? AppColors.onGoldSoft : AppColors.muted,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(query, style: puntoText(16, 22, weight: FontWeight.w500)),
                    if (found)
                      Text(
                        placeName!,
                        style: puntoText(14, 19, color: AppColors.muted),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              const Icon(PuntoIcons.reuse, size: 20, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pantalla vacía con ilustración, explicación y una acción.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onAction,
    this.actionIcon,
  });

  final String title;
  final String message;
  final String actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ExcludeSemantics(
              child: CustomPaint(size: Size(200, 150), painter: _EmptyPainter()),
            ),
            const SizedBox(height: 24),
            Text(
              title,
              textAlign: TextAlign.center,
              style: puntoText(
                21,
                27,
                weight: FontWeight.w700,
                color: AppColors.navy,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: puntoText(16, 23, color: const Color(0xFF46536B)),
            ),
            const SizedBox(height: 24),
            PuntoButton(
              label: actionLabel,
              icon: actionIcon,
              expand: false,
              onPressed: onAction,
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyPainter extends CustomPainter {
  const _EmptyPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final road = Paint()
      ..color = const Color(0xFFD3DDEC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(10, 110), const Offset(190, 110), road);
    canvas.drawLine(const Offset(60, 110), const Offset(60, 20), road);
    canvas.drawLine(const Offset(140, 110), const Offset(140, 146), road);

    final block = Paint()..color = const Color(0xFFE1E8F3);
    for (final rect in const [
      Rect.fromLTWH(76, 28, 50, 62),
      Rect.fromLTWH(10, 40, 34, 50),
      Rect.fromLTWH(156, 50, 34, 42),
    ]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(8)),
        block,
      );
    }

    final pin = Path()
      ..moveTo(140, 112)
      ..cubicTo(140, 112, 166, 89, 166, 66)
      ..arcToPoint(
        const Offset(114, 66),
        radius: const Radius.circular(26),
        clockwise: false,
      )
      ..cubicTo(114, 89, 140, 112, 140, 112)
      ..close();
    canvas.drawPath(pin, Paint()..color = AppColors.navy);
    canvas.drawCircle(const Offset(140, 66), 10, Paint()..color = AppColors.gold);
  }

  @override
  bool shouldRepaint(covariant _EmptyPainter oldDelegate) => false;
}

/// Contenido del panel de cuenta. Se abre con showModalBottomSheet y
/// `showDragHandle: false`, porque la barra ya está incluida.
class AccountSheet extends StatelessWidget {
  const AccountSheet({
    super.key,
    required this.name,
    required this.email,
    required this.onRequests,
    required this.onSignOut,
  });

  final String name;
  final String email;
  final VoidCallback onRequests;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty
        ? '?'
        : name.trim().characters.first.toUpperCase();

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SheetHandle(),
            const SizedBox(height: 20),
            Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: AppColors.navy,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    initial,
                    textScaler: TextScaler.noScaling,
                    style: puntoText(
                      23,
                      28,
                      weight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: puntoText(19, 25, weight: FontWeight.w700)),
                      const SizedBox(height: 2),
                      Text(email, style: puntoText(15, 18, color: AppColors.muted)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const Divider(height: 1, thickness: 1, color: Color(0xFFE8EDF5)),
            const SizedBox(height: 8),
            _row(PuntoIcons.request, 'Mis solicitudes', AppColors.ink, onRequests),
            _row(PuntoIcons.logout, 'Cerrar sesión', AppColors.danger, onSignOut),
          ],
        ),
      ),
    );
  }

  Widget _row(IconData icon, String label, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        constraints: const BoxConstraints(minHeight: 60),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          children: [
            Icon(icon, size: 22, color: color),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: puntoText(17, 22, weight: FontWeight.w500, color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Barra de 40x4 de los paneles inferiores.
class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 4,
      decoration: BoxDecoration(
        color: AppColors.lineStrong,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }
}
