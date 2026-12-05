import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/ui_controls.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppCover.ink,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = math.max(constraints.maxHeight, 760.0);
          return SingleChildScrollView(
            child: SizedBox(
              height: height,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      const _WelcomeTop(),
                      Expanded(
                        child: LayoutBuilder(
                          builder: (context, art) {
                            return Stack(
                              clipBehavior: Clip.none,
                              children: [
                                const Positioned.fill(child: _WelcomeArt()),
                                Positioned(
                                  right: -6,
                                  top: art.maxHeight * 0.35,
                                  child: const _ScoreFloat(),
                                ),
                                Positioned(
                                  left: 24,
                                  top: art.maxHeight * 0.58,
                                  child: const _VerifiedFloat(),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                      const _WelcomeCopy(),
                      const _WelcomeFoot(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WelcomeTop extends StatelessWidget {
  const _WelcomeTop();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const BrandMark(paper: true),
        const SizedBox(width: 9),
        Text(
          'Throughline',
          style: AppText.display(
            context,
            size: 18,
            color: AppCover.paper,
            height: 1,
            letterSpacing: -0.2,
          ),
        ),
        const Spacer(),
        Text(
          'LONDON  —  BETA',
          style: AppText.mono(
            context,
            size: 8,
            color: AppCover.muted,
            letterSpacing: 0.9,
          ),
        ),
      ],
    );
  }
}

class _WelcomeCopy extends StatelessWidget {
  const _WelcomeCopy();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ACCESS, ROUTED',
          style: AppText.mono(
            context,
            size: 9.5,
            color: AppCover.signal,
            weight: FontWeight.w600,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 13),
        Semantics(
          header: true,
          child: Text(
            'Every body has\na way through.',
            style: AppText.display(
              context,
              size: 47,
              color: AppCover.paper,
              height: 0.98,
              letterSpacing: -2.1,
            ),
          ),
        ),
        const SizedBox(height: 14),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 316),
          child: Text(
            'Find step-free routes, working lifts, quiet streets, and places that actually work for you.',
            style: AppText.ui(
              context,
              size: 15,
              color: AppCover.muted,
              height: 1.55,
            ),
          ),
        ),
        const SizedBox(height: 22),
        AppButton(
          label: 'Find my way',
          icon: Icons.chevron_right_rounded,
          variant: AppButtonVariant.signal,
          onPressed: () => context.go('/plan'),
        ),
        const SizedBox(height: 2),
        AppButton(
          label: 'Explore Throughline Plus',
          variant: AppButtonVariant.coverQuiet,
          onPressed: () => context.push('/plus'),
        ),
      ],
    );
  }
}

class _WelcomeFoot extends StatelessWidget {
  const _WelcomeFoot();

  @override
  Widget build(BuildContext context) {
    const items = ['10 verified corridors', '500 places', 'Live barriers'];
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 20),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 5,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0)
              Container(
                width: 4,
                height: 4,
                margin: const EdgeInsets.only(right: 2),
                decoration: const BoxDecoration(
                  color: AppCover.signal,
                  shape: BoxShape.circle,
                ),
              ),
            Text(
              items[i].toUpperCase(),
              style: AppText.mono(
                context,
                size: 7.5,
                color: AppCover.paper.withValues(alpha: 0.5),
                letterSpacing: 0.65,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ScoreFloat extends StatelessWidget {
  const _ScoreFloat();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 82,
      padding: const EdgeInsets.fromLTRB(12, 9, 12, 11),
      decoration: BoxDecoration(
        color: AppCover.paper,
        borderRadius: BorderRadius.circular(13),
        boxShadow: const [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ACCESS',
            style: AppText.mono(
              context,
              size: 7,
              color: const Color(0xFF5A6A72),
              letterSpacing: 1.1,
            ),
          ),
          Text(
            '94',
            style: AppText.display(
              context,
              size: 32,
              color: AppCover.ink,
              height: 1,
              letterSpacing: -1.2,
            ),
          ),
          Text(
            'Excellent',
            style: AppText.ui(
              context,
              size: 10,
              weight: FontWeight.w700,
              color: AppCover.tealDeep,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _VerifiedFloat extends StatelessWidget {
  const _VerifiedFloat();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xB807141B),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppCover.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_rounded, size: 14, color: AppCover.signal),
          const SizedBox(width: 7),
          Text(
            'Lift verified today',
            style: AppText.ui(
              context,
              size: 10,
              weight: FontWeight.w500,
              color: AppCover.paper,
              height: 1.1,
            ),
          ),
        ],
      ),
    );
  }
}

class _WelcomeArt extends StatelessWidget {
  const _WelcomeArt();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(painter: _WelcomeArtPainter()),
    );
  }
}

class _WelcomeArtPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const vw = 390.0;
    const vh = 470.0;
    final scale = math.max(size.width / vw, size.height / vh);
    final dx = (size.width - vw * scale) / 2;
    final dy = (size.height - vh * scale) / 2;

    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate(dx, dy);
    canvas.scale(scale);

    final grid = Paint()
      ..color = AppCover.paper.withValues(alpha: 0.07)
      ..strokeWidth = 0.8;
    for (final y in [70.0, 156.0, 242.0, 328.0]) {
      canvas.drawLine(Offset(0, y), const Offset(390, 0) + Offset(0, y), grid);
    }
    for (final x in [70.0, 156.0, 242.0, 328.0]) {
      canvas.drawLine(Offset(x, 0), Offset(x, 470), grid);
    }

    final road = Path()
      ..moveTo(-30, 392)
      ..cubicTo(50, 374, 78, 300, 156, 296)
      ..cubicTo(234, 292, 256, 354, 330, 318)
      ..cubicTo(378, 294, 402, 294, 442, 300);
    canvas.drawPath(
      road,
      Paint()
        ..color = AppCover.paper.withValues(alpha: 0.11)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 30
        ..strokeCap = StrokeCap.round,
    );

    final thinRoad = Path()
      ..moveTo(52, -20)
      ..cubicTo(64, 72, 32, 100, 42, 194)
      ..cubicTo(52, 288, 76, 332, 54, 480);
    canvas.drawPath(
      thinRoad,
      Paint()
        ..color = AppCover.paper.withValues(alpha: 0.11)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round,
    );

    final route = Path()
      ..moveTo(28, 398)
      ..cubicTo(90, 396, 98, 332, 156, 322)
      ..cubicTo(214, 312, 230, 344, 260, 300)
      ..cubicTo(290, 256, 286, 220, 354, 196);

    canvas.drawPath(
      route,
      Paint()
        ..color = AppCover.teal.withValues(alpha: 0.78)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 20
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      route,
      Paint()
        ..color = AppCover.signal
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(
      const Offset(28, 398),
      10,
      Paint()..color = AppCover.paper,
    );
    canvas.drawCircle(
      const Offset(28, 398),
      4,
      Paint()..color = AppCover.ink,
    );
    canvas.drawCircle(
      const Offset(354, 196),
      14,
      Paint()..color = AppCover.signal,
    );
    canvas.drawCircle(
      const Offset(354, 196),
      5,
      Paint()..color = AppCover.ink,
    );

    _label(canvas, 'YOUR START', 42, 370);
    _label(canvas, 'TATE MODERN', 262, 176);
    _label(canvas, 'SOUTH BANK', 252, 267);
    _label(canvas, 'WESTMINSTER', 50, 222);

    canvas.restore();
  }

  void _label(Canvas canvas, String text, double x, double y) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          fontFamily: 'PlexMono',
          fontSize: 7.5,
          letterSpacing: 1.1,
          color: AppCover.paper.withValues(alpha: 0.55),
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, Offset(x, y - painter.height));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
