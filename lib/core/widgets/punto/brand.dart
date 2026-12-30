import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import 'punto_icons.dart';
import 'punto_text.dart';

/// Marca: marcador blanco con punto dorado sobre azul.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: CustomPaint(size: Size.square(size), painter: const _MarkPainter()),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 48);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, 48, 48),
        const Radius.circular(14),
      ),
      Paint()..color = AppColors.navy,
    );
    final pin = Path()
      ..moveTo(24, 40)
      ..cubicTo(24, 40, 36, 29.5, 36, 20)
      ..arcToPoint(
        const Offset(12, 20),
        radius: const Radius.circular(12),
        clockwise: false,
      )
      ..cubicTo(12, 29.5, 24, 40, 24, 40)
      ..close();
    canvas.drawPath(pin, Paint()..color = Colors.white);
    canvas.drawCircle(const Offset(24, 20), 5.5, Paint()..color = AppColors.gold);
  }

  @override
  bool shouldRepaint(covariant _MarkPainter oldDelegate) => false;
}

/// Avatar circular de 38 dentro de una zona táctil de 48.
class AccountButton extends StatelessWidget {
  const AccountButton({
    super.key,
    required this.initial,
    required this.onPressed,
    this.onDark = false,
    this.loading = false,
    this.tooltip = 'Tu cuenta',
  });

  /// Letra del usuario; null cuando no hay sesión (muestra el ícono de persona).
  final String? initial;
  final VoidCallback? onPressed;
  final bool onDark;
  final bool loading;
  final String tooltip;

  @override
  Widget build(BuildContext context) {
    final Widget child;
    if (loading) {
      child = const SizedBox.square(
        dimension: 18,
        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.navy),
      );
    } else if (initial == null) {
      child = const Icon(PuntoIcons.user, size: 20, color: AppColors.navy);
    } else {
      child = Text(
        initial!,
        textScaler: TextScaler.noScaling,
        style: puntoText(16, 20, weight: FontWeight.w700, color: AppColors.navy),
      );
    }

    return IconButton(
      tooltip: tooltip,
      onPressed: loading ? null : onPressed,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      icon: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: onDark ? Colors.white : AppColors.blueSoft,
          shape: BoxShape.circle,
        ),
        child: child,
      ),
    );
  }
}

/// Aspecto del selector de campus. No abre nada por sí solo: se usa como
/// `child` del selector que ya existe.
class CampusLabel extends StatelessWidget {
  const CampusLabel({super.key, required this.name, this.onDark = false});

  final String name;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final color = onDark ? Colors.white : AppColors.muted;
    final label = Text(
      'Campus $name',
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: onDark
          ? puntoText(16, 20, weight: FontWeight.w600, color: color)
          : puntoText(14, 20, weight: FontWeight.w500, color: color),
    );

    return SizedBox(
      height: onDark ? 48 : 24,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (onDark) ...[
            Icon(PuntoIcons.pin, size: 20, color: color),
            const SizedBox(width: 8),
          ],
          Flexible(child: label),
          SizedBox(width: onDark ? 8 : 4),
          Icon(PuntoIcons.chevronDown, size: onDark ? 16 : 14, color: color),
        ],
      ),
    );
  }
}

/// Encabezado blanco de la conversación. Alto: barra de estado + 58.
class ChatHeader extends StatelessWidget {
  const ChatHeader({super.key, required this.campus, required this.account});

  final Widget campus;
  final Widget account;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.paddingOf(context).top,
        12,
        10,
      ),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          const BrandMark(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Punto Exacto',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: puntoText(
                    19,
                    24,
                    weight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
                campus,
              ],
            ),
          ),
          account,
        ],
      ),
    );
  }
}

/// Título grande de Favoritos, Historial y Mis solicitudes (28/34),
/// o título de 20 con flecha cuando recibe [onBack].
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, this.onBack, this.action});

  final String title;
  final VoidCallback? onBack;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        onBack == null ? 20 : 8,
        MediaQuery.paddingOf(context).top + 2,
        8,
        10,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: [
            if (onBack != null) ...[
              IconButton(
                tooltip: 'Volver',
                onPressed: onBack,
                icon: const Icon(PuntoIcons.back, size: 24, color: AppColors.navy),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(
              child: Text(
                title,
                style: puntoText(
                  onBack == null ? 28 : 20,
                  34,
                  weight: FontWeight.w700,
                  color: AppColors.navy,
                  spacing: -0.3,
                ),
              ),
            ),
            ?action,
          ],
        ),
      ),
    );
  }
}

/// Botón de ícono de 48x48 en azul marino.
class PlainIconButton extends StatelessWidget {
  const PlainIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.size = 22,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final double size;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      padding: EdgeInsets.zero,
      icon: Icon(icon, size: size, color: AppColors.navy),
    );
  }
}

/// Botón de 52 de alto y radio 16. Principal (azul) o secundario (blanco).
class PuntoButton extends StatelessWidget {
  const PuntoButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.secondary = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool secondary;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final foreground = secondary ? AppColors.navy : Colors.white;
    final button = TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: const Size(64, 52),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        backgroundColor: secondary ? AppColors.surface : AppColors.navy,
        foregroundColor: foreground,
        disabledBackgroundColor: AppColors.line,
        disabledForegroundColor: AppColors.muted,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: secondary
              ? const BorderSide(color: AppColors.lineStrong)
              : BorderSide.none,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 20),
            const SizedBox(width: 10),
          ],
          Flexible(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: puntoText(
                16,
                20,
                weight: FontWeight.w600,
                color: onPressed == null ? AppColors.muted : foreground,
              ),
            ),
          ),
        ],
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}
