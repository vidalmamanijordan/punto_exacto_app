import 'package:flutter/widgets.dart';

import '../../theme/app_colors.dart';

/// Estilo de texto con el alto de línea exacto del mockup.
TextStyle puntoText(
  double size,
  double line, {
  FontWeight weight = FontWeight.w400,
  Color color = AppColors.ink,
  double spacing = 0,
}) {
  return TextStyle(
    fontFamily: 'Figtree',
    fontSize: size,
    height: line / size,
    fontWeight: weight,
    color: color,
    letterSpacing: spacing,
    leadingDistribution: TextLeadingDistribution.even,
    decoration: TextDecoration.none,
  );
}
