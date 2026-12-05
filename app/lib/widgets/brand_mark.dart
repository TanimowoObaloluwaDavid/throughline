import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class BrandMark extends StatelessWidget {
  const BrandMark({
    super.key,
    this.size = 32,
    this.paper = false,
    this.showBackground = true,
  });

  final double size;
  final bool paper;
  final bool showBackground;

  @override
  Widget build(BuildContext context) {
    final background = showBackground
        ? (paper ? AppCover.paper : AppCover.ink)
        : Colors.transparent;
    final stroke = paper ? AppCover.ink : AppCover.paper;
    final dot = paper ? AppCover.teal : AppCover.signal;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: CustomPaint(
        painter: _MarkPainter(stroke: stroke, dot: dot),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter({required this.stroke, required this.dot});

  final Color stroke;
  final Color dot;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 32;
    final paint = Paint()
      ..color = stroke
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      ..moveTo(8 * s, 27 * s)
      ..lineTo(8 * s, 17 * s)
      ..cubicTo(8 * s, 12 * s, 12 * s, 9 * s, 17 * s, 9 * s)
      ..lineTo(24 * s, 9 * s);
    canvas.drawPath(path, paint);

    final base = Path()
      ..moveTo(8 * s, 27 * s)
      ..lineTo(15 * s, 27 * s);
    canvas.drawPath(base, paint);

    canvas.drawCircle(
      Offset(26 * s, 9 * s),
      2.5 * s,
      Paint()..color = dot,
    );
  }

  @override
  bool shouldRepaint(covariant _MarkPainter oldDelegate) {
    return oldDelegate.stroke != stroke || oldDelegate.dot != dot;
  }
}
