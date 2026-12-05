import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/access_score.dart';
import '../widgets/app_icons.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/ui_controls.dart';

class PlaceScreen extends ConsumerWidget {
  const PlaceScreen({super.key, this.placeId = 'tate'});

  final String placeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final place = placeById(placeId) ?? nearbyPlaces.first;
    final savedIds = ref.watch(savedPlaceIdsProvider);
    final saved = savedIds.contains(place.id);
    final scheme = Theme.of(context).colorScheme;
    final top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 108),
            child: Column(
              children: [
                SizedBox(
                  height: 254,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const CustomPaint(painter: _PlaceHeroPainter()),
                      Positioned(
                        left: 20,
                        right: 20,
                        top: top + 12,
                        child: Row(
                          children: [
                            AppIconButton(
                              icon: AppIcons.forKey('back'),
                              tooltip: 'Back',
                              onPressed: () =>
                                  context.canPop() ? context.pop() : context.go('/map'),
                            ),
                            const Spacer(),
                            AppIconButton(
                              icon: saved
                                  ? AppIcons.forKey('bookmark-filled')
                                  : AppIcons.forKey('bookmark'),
                              tooltip: saved ? 'Remove saved place' : 'Save place',
                              selected: saved,
                              onPressed: () {
                                final next = <String>{...savedIds};
                                if (saved) {
                                  next.remove(place.id);
                                } else {
                                  next.add(place.id);
                                }
                                ref.read(savedPlaceIdsProvider.notifier).state =
                                    next;
                                showAppToast(
                                  context,
                                  saved ? 'Place removed' : 'Place saved',
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            AppIconButton(
                              icon: AppIcons.forKey('share'),
                              tooltip: 'Share place',
                              onPressed: () =>
                                  showAppToast(context, 'Place link copied'),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: 20,
                        bottom: 38,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xE60B1F2A),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            'AUDITED 14 NOV 2026',
                            style: AppText.mono(
                              context,
                              size: 8,
                              color: AppCover.paper,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -24),
                  child: Container(
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerLowest,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SheetHandle(width: 38),
                          const SizedBox(height: 20),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const MonoLabel('GALLERY  ·  BANKSIDE', size: 9),
                                    const SizedBox(height: 6),
                                    Text(
                                      place.name,
                                      style: AppText.display(
                                        context,
                                        size: 34,
                                        height: 1.05,
                                        letterSpacing: -1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      'Bankside, London SE1 9TG',
                                      style: AppText.ui(
                                        context,
                                        size: 12,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              AccessScore(score: place.score, size: 72),
                            ],
                          ),
                          const SizedBox(height: 15),
                          const VerificationBanner(
                            text:
                                'Verified 3 weeks ago by Throughline audit',
                          ),
                          const SizedBox(height: 13),
                          SectionHeader(
                            title: 'At a glance',
                            action: 'All 18',
                            onAction: () =>
                                showAppToast(context, 'All 18 attributes'),
                          ),
                          const SizedBox(height: 9),
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                            childAspectRatio: 3.6,
                            children: const [
                              _GlanceCard(
                                icon: Icons.door_front_door_outlined,
                                label: 'Entrance',
                                value: 'Step-free',
                              ),
                              _GlanceCard(
                                icon: Icons.elevator_outlined,
                                label: 'Lifts',
                                value: 'All floors',
                              ),
                              _GlanceCard(
                                icon: Icons.accessible_rounded,
                                label: 'Toilet',
                                value: 'Level 0 + 2',
                              ),
                              _GlanceCard(
                                icon: Icons.waves_rounded,
                                label: 'Floor',
                                value: 'Smooth',
                              ),
                              _GlanceCard(
                                icon: Icons.chair_outlined,
                                label: 'Seating',
                                value: 'Throughout',
                              ),
                              _GlanceCard(
                                icon: Icons.volume_up_outlined,
                                label: 'Noise',
                                value: 'Quiet before 11',
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Hairline(),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'What to expect',
                                  style: AppText.ui(
                                    context,
                                    size: 18,
                                    weight: FontWeight.w700,
                                    letterSpacing: -0.35,
                                  ),
                                ),
                              ),
                              Icon(
                                Icons.keyboard_arrow_up_rounded,
                                size: 21,
                                color: scheme.onSurface,
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'The Turbine Hall entrance is level, with automatic doors and a wide, smooth concourse. Lifts to all galleries are working and signed with high-contrast tactile plates.',
                            style: AppText.ui(
                              context,
                              size: 13,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            'Accessible toilets are on levels 0 and 2. A quiet room is available on level 4; ask at the information desk. The riverside terrace is exposed and can be loud at peak times.',
                            style: AppText.ui(
                              context,
                              size: 13,
                              height: 1.55,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Row(
                            children: const [
                              Expanded(
                                child: _AuditPhoto(
                                  label: 'Entrance',
                                  color: Color(0xFFD6E8E6),
                                  icon: Icons.door_front_door_outlined,
                                ),
                              ),
                              SizedBox(width: 7),
                              Expanded(
                                child: _AuditPhoto(
                                  label: 'Lift',
                                  color: Color(0xFFFBF1C9),
                                  icon: Icons.elevator_outlined,
                                ),
                              ),
                              SizedBox(width: 7),
                              Expanded(
                                child: _AuditPhoto(
                                  label: 'Toilet',
                                  color: Color(0xFFE3F0EE),
                                  icon: Icons.accessible_rounded,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          InkWell(
                            onTap: () => context.push('/report'),
                            borderRadius: BorderRadius.circular(8),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.flag_outlined,
                                    size: 16,
                                    color: scheme.primary,
                                  ),
                                  const SizedBox(width: 7),
                                  Text(
                                    'Report an issue here',
                                    style: AppText.ui(
                                      context,
                                      size: 11.5,
                                      weight: FontWeight.w700,
                                      color: scheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: StickyFooter(
              child: Row(
                children: [
                  AppIconButton(
                    icon: saved
                        ? AppIcons.forKey('bookmark-filled')
                        : AppIcons.forKey('bookmark'),
                    tooltip: saved ? 'Remove saved place' : 'Save place',
                    selected: saved,
                    size: 54,
                    onPressed: () {
                      final next = <String>{...savedIds};
                      if (saved) {
                        next.remove(place.id);
                      } else {
                        next.add(place.id);
                      }
                      ref.read(savedPlaceIdsProvider.notifier).state = next;
                    },
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppButton(
                      label: 'Route here',
                      icon: Icons.chevron_right_rounded,
                      onPressed: () => context.push('/options'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlaceHeroPainter extends CustomPainter {
  const _PlaceHeroPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const vw = 390.0;
    const vh = 280.0;
    final scale = math.max(size.width / vw, size.height / vh);
    final dx = (size.width - vw * scale) / 2;
    final dy = (size.height - vh * scale) / 2;
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate(dx, dy);
    canvas.scale(scale);

    final fill = Paint()..isAntiAlias = true;
    canvas.drawRect(
      const Rect.fromLTWH(0, 0, vw, vh),
      fill..color = const Color(0xFFD6E8E6),
    );

    canvas.drawCircle(
      const Offset(320, 52),
      34,
      fill..color = const Color(0xFFF2C94C).withValues(alpha: 0.9),
    );

    final water = Path()
      ..moveTo(0, 230)
      ..cubicTo(78, 212, 132, 240, 204, 230)
      ..cubicTo(276, 220, 316, 206, 390, 222)
      ..lineTo(390, 280)
      ..lineTo(0, 280)
      ..close();
    canvas.drawPath(
      water,
      fill..color = const Color(0xFF0E6B6B).withValues(alpha: 0.18),
    );

    final shore = Path()
      ..moveTo(0, 232)
      ..cubicTo(84, 216, 140, 242, 212, 230)
      ..cubicTo(284, 218, 328, 210, 390, 226);
    canvas.drawPath(
      shore,
      Paint()
        ..color = const Color(0xFF0E6B6B).withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    canvas.drawRect(
      const Rect.fromLTWH(32, 112, 240, 118),
      fill..color = const Color(0xFFA63D22),
    );
    canvas.drawRect(
      const Rect.fromLTWH(292, 74, 42, 156),
      fill..color = const Color(0xFF7E2E1B),
    );
    canvas.drawRect(
      const Rect.fromLTWH(288, 66, 50, 10),
      fill..color = const Color(0xFF0B1F2A),
    );
    canvas.drawRect(
      const Rect.fromLTWH(60, 88, 110, 26),
      fill..color = const Color(0xFF0B1F2A),
    );
    canvas.drawRect(
      const Rect.fromLTWH(60, 88, 110, 4),
      fill..color = const Color(0xFFF2C94C),
    );

    for (final x in [70.0, 118.0, 166.0, 214.0]) {
      canvas.drawRect(
        Rect.fromLTWH(x, 136, 34, 60),
        fill..color = const Color(0xFF0B1F2A).withValues(alpha: 0.82),
      );
      canvas.drawRect(
        Rect.fromLTWH(x + 6, 146, 22, 5),
        fill..color = const Color(0xFFF2C94C).withValues(alpha: 0.68),
      );
    }

    canvas.drawRect(
      const Rect.fromLTWH(300, 108, 26, 122),
      fill..color = AppCover.paper.withValues(alpha: 0.25),
    );

    final brick = Paint()
      ..color = const Color(0xFF0B1F2A).withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;
    for (double y = 112; y < 230; y += 8) {
      canvas.drawLine(Offset(32, y), Offset(272, y), brick);
    }
    for (double y = 112; y < 230; y += 16) {
      for (double x = 32; x < 272; x += 18) {
        canvas.drawLine(Offset(x, y), Offset(x, y + 8), brick);
        canvas.drawLine(
          Offset(x + 9, y + 8),
          Offset(x + 9, y + 16),
          brick,
        );
      }
    }

    canvas.drawLine(
      const Offset(0, 204),
      const Offset(390, 204),
      Paint()
        ..color = const Color(0xFF0B1F2A).withValues(alpha: 0.35)
        ..strokeWidth = 2,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GlanceCard extends StatelessWidget {
  const _GlanceCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Row(
        children: [
          Container(
            width: 25,
            height: 25,
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(icon, size: 14, color: scheme.onPrimaryContainer),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppText.ui(
                    context,
                    size: 8.5,
                    color: scheme.onSurfaceVariant,
                    height: 1.15,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.ui(
                    context,
                    size: 10,
                    weight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AuditPhoto extends StatelessWidget {
  const _AuditPhoto({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -8,
            bottom: -8,
            child: Icon(
              icon,
              size: 60,
              color: const Color(0xFF0B1F2A).withValues(alpha: 0.09),
            ),
          ),
          Positioned(
            left: 8,
            bottom: 7,
            child: Text(
              label,
              style: AppText.ui(
                context,
                size: 9,
                weight: FontWeight.w700,
                color: const Color(0xFF0B1F2A),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

