import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum AccessScoreStyle { ring, badge, pill }

class AccessScore extends StatelessWidget {
  const AccessScore({
    super.key,
    required this.score,
    this.size = 78,
    this.compact = false,
    this.style = AccessScoreStyle.ring,
  });

  final int score;
  final double size;
  final bool compact;
  final AccessScoreStyle style;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    if (style == AccessScoreStyle.badge) {
      return Semantics(
        label: 'Access score $score out of 100',
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: scheme.inverseSurface,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$score',
                  style: AppText.display(
                    context,
                    size: compact ? 19 : 22,
                    color: scheme.onInverseSurface,
                    height: 0.95,
                    letterSpacing: -0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'ACCESS',
                  style: AppText.mono(
                    context,
                    size: 8,
                    color: scheme.secondary,
                    weight: FontWeight.w600,
                    letterSpacing: 0.65,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (style == AccessScoreStyle.pill) {
      return Semantics(
        label: 'Access score $score out of 100',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: scheme.inverseSurface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$score',
                style: AppText.display(
                  context,
                  size: 18,
                  color: scheme.onInverseSurface,
                  height: 0.95,
                  letterSpacing: -0.6,
                ),
              ),
              const SizedBox(width: 4),
              Padding(
                padding: const EdgeInsets.only(bottom: 1),
                child: Text(
                  'ACCESS',
                  style: AppText.mono(
                    context,
                    size: 8,
                    color: scheme.secondary,
                    weight: FontWeight.w600,
                    letterSpacing: 0.55,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final background = scheme.surface;
    final foreground = scheme.onSurface;
    final ring = scheme.primary;
    final track = scheme.outlineVariant;

    return Semantics(
      label: 'Access score $score out of 100',
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _RingPainter(
            progress: score / 100,
            ring: ring,
            track: track,
            background: background,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$score',
                  style: AppText.display(
                    context,
                    size: compact ? 20 : 30,
                    color: foreground,
                    height: 0.95,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'ACCESS',
                  style: AppText.mono(
                    context,
                    size: 8,
                    color: scheme.onSurfaceVariant,
                    weight: FontWeight.w600,
                    letterSpacing: 0.8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.ring,
    required this.track,
    required this.background,
  });

  final double progress;
  final Color ring;
  final Color track;
  final Color background;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final stroke = size.width * 0.055;
    final radius = (size.width - stroke) / 2;

    canvas.drawCircle(center, radius, Paint()..color = background);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = track
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      math.pi * 2 * progress,
      false,
      Paint()
        ..color = ring
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.ring != ring ||
        oldDelegate.track != track ||
        oldDelegate.background != background;
  }
}
