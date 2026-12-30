import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Plano del inicio. Siempre ocupa TODO el ancho y se alinea abajo:
/// nunca se encoge según el alto, para que la ruta no cruce el título.
class CampusPlanPainter extends CustomPainter {
  const CampusPlanPainter();

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    if (size.width >= 600) {
      _paintWide(canvas, size);
    } else {
      _paintPhone(canvas, size);
    }
  }

  void _paintPhone(Canvas canvas, Size size) {
    final scale = size.width / 390;
    canvas.translate(0, size.height - 372 * scale);
    canvas.scale(scale);

    final roads = Path()
      ..moveTo(-20, 252)
      ..lineTo(150, 252)
      ..quadraticBezierTo(170, 252, 170, 272)
      ..lineTo(170, 400)
      ..moveTo(150, 252)
      ..lineTo(300, 252)
      ..quadraticBezierTo(322, 252, 322, 230)
      ..lineTo(322, 196)
      ..quadraticBezierTo(322, 176, 342, 176)
      ..lineTo(420, 176)
      ..moveTo(322, 230)
      ..lineTo(322, 400)
      ..moveTo(170, 336)
      ..lineTo(322, 336);
    canvas.drawPath(roads, _stroke(AppColors.planRoad, 16));

    _blocks(canvas, 8, const [
      Rect.fromLTWH(18, 270, 126, 54),
      Rect.fromLTWH(18, 338, 60, 60),
      Rect.fromLTWH(192, 274, 108, 42),
      Rect.fromLTWH(192, 354, 108, 40),
      Rect.fromLTWH(344, 200, 70, 80),
      Rect.fromLTWH(344, 298, 70, 90),
    ]);

    final route = Path()
      ..moveTo(44, 252)
      ..lineTo(300, 252)
      ..quadraticBezierTo(322, 252, 322, 230)
      ..lineTo(322, 206);
    canvas.drawPath(route, _stroke(Colors.white, 5));
    _points(canvas, const Offset(44, 252), 9, 5, const Offset(322, 196), 13, 4, 30);
  }

  void _paintWide(Canvas canvas, Size size) {
    final scale = size.height / 420;
    canvas.translate(size.width - 1084 * scale, 0);
    canvas.scale(scale);

    final roads = Path()
      ..moveTo(480, 330)
      ..lineTo(1120, 330)
      ..moveTo(620, 330)
      ..lineTo(620, 460)
      ..moveTo(620, 330)
      ..lineTo(620, 200)
      ..quadraticBezierTo(620, 176, 644, 176)
      ..lineTo(860, 176)
      ..quadraticBezierTo(884, 176, 884, 152)
      ..lineTo(884, -20)
      ..moveTo(884, 176)
      ..lineTo(884, 330)
      ..moveTo(884, 100)
      ..lineTo(1120, 100)
      ..moveTo(740, 176)
      ..lineTo(740, -20)
      ..moveTo(-1200, 390)
      ..lineTo(400, 390)
      ..quadraticBezierTo(440, 390, 460, 360)
      ..lineTo(480, 330);
    canvas.drawPath(roads, _stroke(AppColors.planRoad, 22));

    _blocks(canvas, 10, const [
      Rect.fromLTWH(650, 206, 204, 94),
      Rect.fromLTWH(770, -10, 84, 154),
      Rect.fromLTWH(914, 130, 200, 170),
      Rect.fromLTWH(914, -10, 200, 80),
      Rect.fromLTWH(650, 360, 300, 80),
      Rect.fromLTWH(980, 360, 140, 80),
      Rect.fromLTWH(600, 30, 110, 114),
    ]);

    final route = Path()
      ..moveTo(480, 330)
      ..lineTo(620, 330)
      ..lineTo(620, 200)
      ..quadraticBezierTo(620, 176, 644, 176)
      ..lineTo(860, 176)
      ..quadraticBezierTo(884, 176, 884, 152)
      ..lineTo(884, 112);
    canvas.drawPath(route, _stroke(Colors.white, 7));
    _points(canvas, const Offset(480, 330), 12, 6, const Offset(884, 100), 17, 5, 40);
  }

  void _blocks(Canvas canvas, double radius, List<Rect> rects) {
    final paint = Paint()..color = AppColors.planBlock;
    for (final rect in rects) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(radius)),
        paint,
      );
    }
  }

  void _points(
    Canvas canvas,
    Offset start,
    double startRadius,
    double startStroke,
    Offset end,
    double endRadius,
    double endStroke,
    double halo,
  ) {
    canvas.drawCircle(start, startRadius, Paint()..color = AppColors.navy);
    canvas.drawCircle(start, startRadius, _stroke(Colors.white, startStroke));
    canvas.drawCircle(end, halo, Paint()..color = AppColors.gold.withAlpha(46));
    canvas.drawCircle(end, endRadius, Paint()..color = AppColors.gold);
    canvas.drawCircle(end, endRadius, _stroke(Colors.white, endStroke));
  }

  @override
  bool shouldRepaint(covariant CampusPlanPainter oldDelegate) => false;
}
