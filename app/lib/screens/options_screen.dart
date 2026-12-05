import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/access_score.dart';
import '../widgets/route_card.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/ui_controls.dart';

class OptionsScreen extends ConsumerWidget {
  const OptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedId = ref.watch(selectedRouteIdProvider);
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: FlowHeader(
                  eyebrow: '3 OPTIONS',
                  title: 'Routes to Tate Modern',
                  padding: const EdgeInsets.only(top: 12, bottom: 12),
                  trailing: AppIconButton(
                    icon: Icons.share_outlined,
                    tooltip: 'Share route',
                    onPressed: () =>
                        showAppToast(context, 'Route link copied'),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _TripSummary(
                      onSwap: () => showAppToast(
                        context,
                        'Start and destination swapped',
                      ),
                      onLeaveNow: () => showAppToast(
                        context,
                        'Leave time picker opened',
                      ),
                    ),
                    const SizedBox(height: 14),
                    for (var i = 0; i < demoRoutes.length; i++) ...[
                      Builder(
                        builder: (context) {
                          final route = demoRoutes[i];
                          return RouteCard(
                            route: route,
                            selected: route.id == selectedId,
                            onTap: () => ref
                                .read(selectedRouteIdProvider.notifier)
                                .state = route.id,
                            onStart: () {
                              ref
                                  .read(selectedRouteIdProvider.notifier)
                                  .state = route.id;
                              context.push('/navigate');
                            },
                            onPreview: () {
                              ref
                                  .read(selectedRouteIdProvider.notifier)
                                  .state = route.id;
                              context.push('/detail');
                            },
                            onWhy: () => _showWhy(context, route),
                          );
                        },
                      ),
                      if (i != demoRoutes.length - 1)
                        const SizedBox(height: 12),
                    ],
                    const SizedBox(height: 16),
                    Text.rich(
                      TextSpan(
                        text:
                            'Access Scores are based on your profile, verified route data, and live conditions. ',
                        style: AppText.ui(
                          context,
                          size: 9.5,
                          color: scheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                        children: [
                          TextSpan(
                            text: 'How scores work',
                            style: AppText.ui(
                              context,
                              size: 9.5,
                              weight: FontWeight.w700,
                              color: scheme.primary,
                              height: 1.45,
                            ).copyWith(decoration: TextDecoration.underline),
                            recognizer: null,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showWhy(BuildContext context, RouteOption route) async {
    final scheme = Theme.of(context).colorScheme;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SheetHandle(),
                const SizedBox(height: 18),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const MonoLabel('ACCESS SCORE'),
                          const SizedBox(height: 6),
                          Text(
                            'Why ${route.score}?',
                            style: AppText.display(
                              context,
                              size: 33,
                              letterSpacing: -1,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AccessScore(score: route.score, size: 76),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'This score reflects how well the route fits your primary access profile today.',
                  style: AppText.ui(
                    context,
                    size: 12,
                    color: scheme.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 14),
                for (final item in [
                  ('Step-free continuity', '40 / 40', 'No stairs on the route'),
                  ('Working lift', '24 / 25', 'One lift verified 2 days ago'),
                  ('Surface quality', '18 / 20', 'Short cobbled section'),
                  ('Sensory load', '12 / 15', 'Busy at peak times'),
                ]) ...[
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          margin: const EdgeInsets.only(top: 5),
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.$1,
                                style: AppText.ui(
                                  context,
                                  size: 12.5,
                                  weight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                item.$3,
                                style: AppText.ui(
                                  context,
                                  size: 10.5,
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          item.$2,
                          style: AppText.mono(
                            context,
                            size: 9,
                            weight: FontWeight.w600,
                            color: scheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Hairline(),
                ],
                const SizedBox(height: 16),
                AppButton(
                  label: 'Got it',
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TripSummary extends StatelessWidget {
  const _TripSummary({required this.onSwap, required this.onLeaveNow});

  final VoidCallback onSwap;
  final VoidCallback onLeaveNow;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 13, 12, 11),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned(
                      left: 7,
                      top: 20,
                      bottom: 19,
                      child: Container(
                        width: 1.5,
                        color: scheme.outline,
                      ),
                    ),
                    Column(
                      children: [
                        _TripRow(
                          dotColor: scheme.primary,
                          label: 'FROM',
                          value: 'Bankside, SE1',
                        ),
                        const SizedBox(height: 14),
                        _TripRow(
                          dotColor: scheme.secondary,
                          label: 'TO',
                          value: 'Tate Modern',
                          outlined: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              AppIconButton(
                icon: Icons.swap_horiz_rounded,
                tooltip: 'Swap start and destination',
                size: 38,
                onPressed: onSwap,
              ),
            ],
          ),
          const SizedBox(height: 10),
          Hairline(),
          InkWell(
            onTap: onLeaveNow,
            child: Padding(
              padding: const EdgeInsets.only(top: 9, bottom: 1),
              child: Row(
                children: [
                  Icon(
                    Icons.schedule_rounded,
                    size: 15,
                    color: scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Leave now',
                    style: AppText.ui(
                      context,
                      size: 11.5,
                      weight: FontWeight.w500,
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(width: 3),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 16,
                    color: scheme.onSurfaceVariant,
                  ),
                  const Spacer(),
                  Text(
                    'ARRIVE 14:30',
                    style: AppText.mono(
                      context,
                      size: 8,
                      color: scheme.onSurfaceVariant,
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

class _TripRow extends StatelessWidget {
  const _TripRow({
    required this.dotColor,
    required this.label,
    required this.value,
    this.outlined = false,
  });

  final Color dotColor;
  final String label;
  final String value;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        SizedBox(
          width: 16,
          child: Center(
            child: Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: outlined ? scheme.surface : dotColor,
                shape: BoxShape.circle,
                border: outlined
                    ? Border.all(color: dotColor, width: 2)
                    : null,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: AppText.mono(
                context,
                size: 7.5,
                color: scheme.onSurfaceVariant,
                letterSpacing: 0.9,
              ),
            ),
            const SizedBox(height: 1),
            Text(
              value,
              style: AppText.ui(
                context,
                size: 12.5,
                weight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
