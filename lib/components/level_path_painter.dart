import 'package:astro_wiki/app/app_colors.dart';
import 'package:flutter/material.dart';

class LevelPathPainter extends CustomPainter {
  final List<Offset> points;

  LevelPathPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final paint = Paint()
      ..color = AppColors.light
      ..strokeWidth = 6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final prev = points[i - 1];
      final current = points[i];

      // Control point para curva
      final control = Offset((prev.dx + current.dx) / 2, prev.dy);

      path.quadraticBezierTo(control.dx, control.dy, current.dx, current.dy);
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant LevelPathPainter oldDelegate) => true;
}