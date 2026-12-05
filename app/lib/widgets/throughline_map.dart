import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/models.dart';
import '../theme/app_theme.dart';

class ThroughlineMap extends StatelessWidget {
  const ThroughlineMap({
    super.key,
    this.route,
    this.showLabels = true,
    this.backgroundColor,
    this.padding = EdgeInsets.zero,
    this.labelSize = 6.8,
  });

  final MapRoute? route;
  final bool showLabels;
  final Color? backgroundColor;
  final EdgeInsets padding;
  final double labelSize;

  @override
  Widget build(BuildContext context) {
    final colors = MapColors.of(context);
    return Padding(
      padding: padding,
      child: CustomPaint(
        painter: _MapPainter(
          colors: colors,
          route: route,
          showLabels: showLabels,
          backgroundColor: backgroundColor ?? colors.background,
          labelSize: labelSize,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  _MapPainter({
    required this.colors,
    required this.route,
    required this.showLabels,
    required this.backgroundColor,
    required this.labelSize,
  });

  final MapColors colors;
  final MapRoute? route;
  final bool showLabels;
  final Color backgroundColor;
  final double labelSize;

  static const double _vw = 390;
  static const double _vh = 320;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final scale = math.max(size.width / _vw, size.height / _vh);
    final dx = (size.width - _vw * scale) / 2;
    final dy = (size.height - _vh * scale) / 2;

    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate(dx, dy);
    canvas.scale(scale);

    final fill = Paint()..isAntiAlias = true;
    final stroke = Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawRect(
      const Rect.fromLTWH(0, 0, _vw, _vh),
      fill..color = backgroundColor,
    );

    final grid = Paint()
      ..color = colors.grid
      ..strokeWidth = 0.7;
    for (double y = 48; y < _vh; y += 48) {
      canvas.drawLine(Offset(0, y), Offset(_vw, y), grid);
    }
    for (double x = 48; x < _vw; x += 48) {
      canvas.drawLine(Offset(x, 0), Offset(x, _vh), grid);
    }

    fill.color = colors.park;
    canvas.drawRect(const Rect.fromLTWH(26, 24, 104, 54), fill);
    canvas.drawRect(const Rect.fromLTWH(276, 212, 92, 72), fill);
    canvas.drawRect(const Rect.fromLTWH(218, 20, 70, 42), fill);

    final water = Path()
      ..moveTo(0, 262)
      ..cubicTo(60, 242, 103, 274, 154, 262)
      ..cubicTo(205, 250, 240, 227, 286, 242)
      ..cubicTo(332, 257, 356, 264, 390, 258)
      ..lineTo(390, 320)
      ..lineTo(0, 320)
      ..close();
    canvas.drawPath(water, fill..color = colors.water);

    final buildings = <Rect>[
      const Rect.fromLTWH(18, 100, 46, 55),
      const Rect.fromLTWH(76, 102, 58, 38),
      const Rect.fromLTWH(148, 100, 38, 58),
      const Rect.fromLTWH(248, 96, 64, 52),
      const Rect.fromLTWH(320, 74, 55, 75),
      const Rect.fromLTWH(18, 172, 55, 58),
      const Rect.fromLTWH(88, 158, 48, 72),
      const Rect.fromLTWH(148, 166, 52, 48),
      const Rect.fromLTWH(214, 154, 48, 50),
      const Rect.fromLTWH(270, 162, 38, 62),
      const Rect.fromLTWH(318, 168, 54, 46),
      const Rect.fromLTWH(68, 60, 32, 30),
      const Rect.fromLTWH(112, 58, 46, 32),
      const Rect.fromLTWH(198, 74, 28, 22),
      const Rect.fromLTWH(238, 64, 20, 24),
      const Rect.fromLTWH(306, 22, 54, 38),
    ];
    for (final building in buildings) {
      canvas.drawRect(building, fill..color = colors.building);
      canvas.drawRect(
        building,
        stroke
          ..color = colors.buildingEdge
          ..strokeWidth = 0.7,
      );
    }

    stroke.strokeWidth = 13;
    stroke.color = colors.roadMajor;
    final majorRoads = <Path>[
      Path()
        ..moveTo(-10, 86)
        ..cubicTo(64, 96, 109, 94, 170, 82)
        ..cubicTo(231, 70, 300, 64, 400, 76),
      Path()
        ..moveTo(-8, 154)
        ..cubicTo(76, 148, 112, 162, 180, 158)
        ..cubicTo(248, 154, 305, 154, 398, 170),
      Path()
        ..moveTo(-8, 236)
        ..cubicTo(72, 238, 118, 228, 187, 226)
        ..cubicTo(256, 224, 311, 238, 395, 234),
      Path()
        ..moveTo(60, -12)
        ..cubicTo(68, 56, 58, 108, 64, 168)
        ..cubicTo(70, 228, 72, 268, 68, 332),
      Path()
        ..moveTo(222, -12)
        ..cubicTo(216, 62, 234, 108, 230, 176)
        ..cubicTo(226, 244, 222, 268, 230, 332),
      Path()
        ..moveTo(334, -12)
        ..cubicTo(326, 70, 344, 120, 336, 190)
        ..cubicTo(328, 260, 326, 274, 334, 332),
    ];
    for (final road in majorRoads) {
      canvas.drawPath(road, stroke);
    }

    stroke
      ..strokeWidth = 5
      ..color = colors.roadMinor;
    canvas.drawLine(const Offset(20, 120), const Offset(226, 120), stroke);
    canvas.drawLine(const Offset(20, 202), const Offset(370, 202), stroke);
    canvas.drawLine(const Offset(106, 40), const Offset(106, 256), stroke);
    canvas.drawLine(const Offset(166, 36), const Offset(166, 278), stroke);
    canvas.drawLine(const Offset(282, 34), const Offset(282, 280), stroke);

    if (showLabels) {
      final labels = <(String, double, double)>[
        ("ST JAMES'S PARK", 36, 54),
        ('SOUTH BANK', 250, 248),
        ('RIVER THAMES', 178, 292),
        ('WESTMINSTER', 74, 136),
        ('WATERLOO', 232, 122),
      ];
      for (final label in labels) {
        _label(canvas, label.$1, label.$2, label.$3, colors.label);
      }
    }

    if (route != null) {
      final path = switch (route!) {
        MapRoute.a => _routeA,
        MapRoute.b => _routeB,
        MapRoute.c => _routeB,
      };
      final end = switch (route!) {
        MapRoute.a => const Offset(322, 118),
        MapRoute.b => const Offset(352, 130),
        MapRoute.c => const Offset(352, 130),
      };
      final origin = switch (route!) {
        MapRoute.a => const Offset(46, 286),
        MapRoute.b => const Offset(44, 280),
        MapRoute.c => const Offset(44, 280),
      };

      stroke
        ..strokeWidth = 15
        ..color = colors.routeShadow;
      canvas.drawPath(path, stroke);
      stroke
        ..strokeWidth = 10
        ..color = colors.routeMain;
      canvas.drawPath(path, stroke);
      stroke
        ..strokeWidth = 3.5
        ..color = colors.routeInner;
      canvas.drawPath(path, stroke);

      fill.color = colors.routeOrigin;
      canvas.drawCircle(origin, 8, fill);
      fill.color = colors.routeOriginCore;
      canvas.drawCircle(origin, 3.5, fill);
      fill.color = colors.routeEnd;
      canvas.drawCircle(end, 10, fill);
      fill.color = colors.routeEndCore;
      canvas.drawCircle(end, 4, fill);
    }

    canvas.restore();
  }

  void _label(Canvas canvas, String text, double x, double y, Color color) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'PlexMono',
          fontSize: labelSize,
          letterSpacing: 1.15,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, Offset(x, y - painter.height));
  }

  static final Path _routeA = Path()
    ..moveTo(46, 286)
    ..cubicTo(100, 282, 104, 246, 136, 234)
    ..cubicTo(168, 222, 186, 237, 206, 208)
    ..cubicTo(226, 179, 224, 150, 260, 136)
    ..cubicTo(296, 122, 298, 128, 322, 118);

  static final Path _routeB = Path()
    ..moveTo(44, 280)
    ..cubicTo(102, 266, 116, 226, 156, 222)
    ..cubicTo(196, 218, 218, 244, 244, 216)
    ..cubicTo(270, 188, 292, 152, 302, 138)
    ..cubicTo(312, 124, 336, 134, 352, 130);

  @override
  bool shouldRepaint(covariant _MapPainter oldDelegate) {
    return oldDelegate.colors != colors ||
        oldDelegate.route != route ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.showLabels != showLabels ||
        oldDelegate.labelSize != labelSize;
  }
}
