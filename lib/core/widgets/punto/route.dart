import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'punto_icons.dart';
import 'punto_text.dart';

/// Botón circular blanco de 52 que flota sobre el mapa.
class MapButton extends StatelessWidget {
  const MapButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.angle = 0,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// Giro del ícono en radianes (brújula).
  final double angle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52,
      height: 52,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Color(0x330B2A5B),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: IconButton(
          tooltip: tooltip,
          onPressed: onPressed,
          icon: Transform.rotate(
            angle: angle,
            child: Icon(icon, size: 24, color: AppColors.navy),
          ),
        ),
      ),
    );
  }
}

/// Marcador del destino, 46x58. Su punta es el borde inferior central:
/// en flutter_map usa `alignment: Alignment.topCenter` en el Marker.
class DestinationPin extends StatelessWidget {
  const DestinationPin({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Destino',
      child: const CustomPaint(size: Size(46, 58), painter: _PinPainter()),
    );
  }
}

class _PinPainter extends CustomPainter {
  const _PinPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final pin = Path()
      ..moveTo(23, 56)
      ..cubicTo(23, 56, 44, 38, 44, 23)
      ..arcToPoint(
        const Offset(2, 23),
        radius: const Radius.circular(21),
        clockwise: false,
      )
      ..cubicTo(2, 38, 23, 56, 23, 56)
      ..close();
    canvas.drawPath(pin, Paint()..color = AppColors.navy);
    canvas.drawPath(
      pin,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = 3,
    );
    canvas.drawCircle(const Offset(23, 23), 8.5, Paint()..color = AppColors.gold);
  }

  @override
  bool shouldRepaint(covariant _PinPainter oldDelegate) => false;
}

/// Foto de 64, nombre y distancia.
class RouteSummary extends StatelessWidget {
  const RouteSummary({
    super.key,
    required this.name,
    required this.distanceMeters,
    required this.minutes,
    this.photo,
  });

  final String name;
  final int distanceMeters;
  final int minutes;

  /// Imagen que ya se usa hoy; null no deja hueco.
  final Widget? photo;

  @override
  Widget build(BuildContext context) {
    final time = minutes < 1 ? 'menos de 1 min a pie' : '$minutes min a pie';

    return Row(
      children: [
        if (photo != null) ...[
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox.square(dimension: 64, child: photo),
          ),
          const SizedBox(width: 14),
        ],
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: puntoText(
                  20,
                  26,
                  weight: FontWeight.w700,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$distanceMeters m, $time',
                style: puntoText(16, 19, color: const Color(0xFF46536B)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Un paso del recorrido.
class RouteStep extends StatelessWidget {
  const RouteStep({
    super.key,
    required this.icon,
    required this.text,
    this.distance,
    this.active = false,
    this.isArrival = false,
  });

  final IconData icon;
  final String text;
  final String? distance;
  final bool active;
  final bool isArrival;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = isArrival
        ? (AppColors.goldSoft, AppColors.onGoldSoft)
        : active
            ? (AppColors.navy, Colors.white)
            : (AppColors.blueSoft, AppColors.navy);

    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            isArrival ? PuntoIcons.pin : icon,
            size: 20,
            color: foreground,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            text,
            style: puntoText(
              16,
              22,
              weight: active ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
        if (distance != null) ...[
          const SizedBox(width: 14),
          Text(
            distance!,
            style: puntoText(
              15,
              18,
              weight: FontWeight.w600,
              color: AppColors.muted,
            ),
          ),
        ],
      ],
    );
  }
}
