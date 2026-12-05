import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/access_score.dart';
import '../widgets/app_icons.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/throughline_map.dart';
import '../widgets/ui_controls.dart';

class RouteDetailScreen extends ConsumerStatefulWidget {
  const RouteDetailScreen({super.key, this.routeId});

  final String? routeId;

  @override
  ConsumerState<RouteDetailScreen> createState() => _RouteDetailScreenState();
}

class _RouteDetailScreenState extends ConsumerState<RouteDetailScreen> {
  bool _whatOpen = true;
  bool _stepsOpen = true;

  @override
  void initState() {
    super.initState();
    final id = widget.routeId;
    if (id != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final route = routeById(id);
        if (route != null) {
          ref.read(selectedRouteIdProvider.notifier).state = route.id;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final route = ref.watch(selectedRouteProvider);
    final savedIds = ref.watch(savedRouteIdsProvider);
    final saved = savedIds.contains(route.id);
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
                  height: 286,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ThroughlineMap(route: route.mapRoute),
                      Positioned(
                        left: 20,
                        right: 20,
                        top: top + 12,
                        child: Row(
                          children: [
                            AppIconButton(
                              icon: AppIcons.forKey('back'),
                              tooltip: 'Back',
                              cover: false,
                              onPressed: () =>
                                  context.canPop() ? context.pop() : context.go('/plan'),
                            ),
                            const Spacer(),
                            AppIconButton(
                              icon: saved
                                  ? AppIcons.forKey('bookmark-filled')
                                  : AppIcons.forKey('bookmark'),
                              tooltip: saved ? 'Remove saved route' : 'Save route',
                              selected: saved,
                              onPressed: () {
                                final next = <String>{...savedIds};
                                if (saved) {
                                  next.remove(route.id);
                                } else {
                                  next.add(route.id);
                                }
                                ref.read(savedRouteIdsProvider.notifier).state = next;
                                showAppToast(
                                  context,
                                  saved ? 'Route removed' : 'Route saved',
                                );
                              },
                            ),
                            const SizedBox(width: 8),
                            AppIconButton(
                              icon: AppIcons.forKey('share'),
                              tooltip: 'Share route',
                              onPressed: () =>
                                  showAppToast(context, 'Route link copied'),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 20,
                        bottom: 38,
                        child: const _MapLegend(),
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
                          const SizedBox(height: 22),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const MonoLabel('STEP-FREE ROUTE', size: 9),
                                    const SizedBox(height: 7),
                                    Text(
                                      route.routeSummary,
                                      style: AppText.display(
                                        context,
                                        size: 34,
                                        height: 1.05,
                                        letterSpacing: -1.2,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '${route.timeMinutes} min · '
                                      '${route.distanceKm.toStringAsFixed(1)} km · '
                                      'Arrive 14:30',
                                      style: AppText.ui(
                                        context,
                                        size: 13.5,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              AccessScore(score: route.score, size: 72),
                            ],
                          ),
                          const SizedBox(height: 16),
                          VerificationBanner(
                            text:
                                'Verified ${route.verifiedDaysAgo} days ago by a community auditor',
                            trailing: 'TL-1842',
                          ),
                          const SizedBox(height: 14),
                          GridView.count(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisCount: 2,
                            mainAxisSpacing: 9,
                            crossAxisSpacing: 9,
                            childAspectRatio: 3.2,
                            children: const [
                              _AttributeCard(
                                icon: Icons.door_front_door_outlined,
                                label: 'Entrance',
                                value: 'Step-free',
                              ),
                              _AttributeCard(
                                icon: Icons.elevator_outlined,
                                label: 'Lift',
                                value: 'Working · 4 min',
                              ),
                              _AttributeCard(
                                icon: Icons.waves_rounded,
                                label: 'Surface',
                                value: 'Smooth',
                              ),
                              _AttributeCard(
                                icon: Icons.terrain_outlined,
                                label: 'Max gradient',
                                value: '4.5%',
                              ),
                              _AttributeCard(
                                icon: Icons.chair_outlined,
                                label: 'Rest points',
                                value: '2 benches',
                              ),
                              _AttributeCard(
                                icon: Icons.accessible_rounded,
                                label: 'Toilet',
                                value: 'At destination',
                              ),
                            ],
                          ),
                          const SizedBox(height: 17),
                          Hairline(),
                          _SectionToggle(
                            title: 'What to expect',
                            open: _whatOpen,
                            onTap: () =>
                                setState(() => _whatOpen = !_whatOpen),
                          ),
                          if (_whatOpen) ...[
                            const SizedBox(height: 10),
                            Text(
                              'Leave Bankside on the wide riverside path. The crossing at Blackfriars is signalised and level, then a working lift takes you to the upper walkway.',
                              style: AppText.ui(
                                context,
                                size: 13.5,
                                height: 1.55,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'One short 4.5% ramp near the gallery entrance. Two benches on the way. The final 120 m is cobbled but has a smooth accessible strip.',
                              style: AppText.ui(
                                context,
                                size: 13.5,
                                height: 1.55,
                              ),
                            ),
                          ],
                          const SizedBox(height: 6),
                          Hairline(),
                          _SectionToggle(
                            title: 'Route steps',
                            open: _stepsOpen,
                            onTap: () =>
                                setState(() => _stepsOpen = !_stepsOpen),
                          ),
                          if (_stepsOpen) const _StepsList(),
                          const SizedBox(height: 10),
                          const _BeforeCard(),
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
                                    'Report an issue on this route',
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
                    tooltip: saved ? 'Remove saved route' : 'Save route',
                    selected: saved,
                    size: 54,
                    onPressed: () {
                      final next = <String>{...savedIds};
                      if (saved) {
                        next.remove(route.id);
                      } else {
                        next.add(route.id);
                      }
                      ref.read(savedRouteIdsProvider.notifier).state = next;
                    },
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppButton(
                      label: 'Start navigation',
                      icon: Icons.chevron_right_rounded,
                      onPressed: () => context.push('/navigate'),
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

class _MapLegend extends StatelessWidget {
  const _MapLegend();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(9),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 23,
            height: 4,
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(99),
            ),
            alignment: Alignment.center,
            child: Container(
              height: 2,
              width: 20,
              color: scheme.secondary,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'Verified step-free',
            style: AppText.ui(
              context,
              size: 9,
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(width: 7),
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: scheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 3),
          Text(
            'Rest point',
            style: AppText.ui(
              context,
              size: 9,
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _AttributeCard extends StatelessWidget {
  const _AttributeCard({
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
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: scheme.primary),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppText.ui(
                    context,
                    size: 9.5,
                    color: scheme.onSurfaceVariant,
                    height: 1.2,
                  ),
                ),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.ui(
                    context,
                    size: 11.5,
                    weight: FontWeight.w700,
                    height: 1.25,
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

class _SectionToggle extends StatelessWidget {
  const _SectionToggle({
    required this.title,
    required this.open,
    required this.onTap,
  });

  final String title;
  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppText.ui(
                  context,
                  size: 18,
                  weight: FontWeight.w700,
                  letterSpacing: -0.35,
                ),
              ),
            ),
            AnimatedRotation(
              turns: open ? 0 : 0.5,
              duration: const Duration(milliseconds: 180),
              child: const Icon(Icons.keyboard_arrow_up_rounded, size: 21),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepsList extends StatelessWidget {
  const _StepsList();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    const steps = [
      ('Head east on Bankside', '280 m · wide pavement', '0:00', Icons.directions_walk_rounded),
      ('Take lift to upper walkway', 'Working · step-free', '0:06', Icons.elevator_outlined),
      ('Bench rest point', 'Optional · 2 seats', '0:12', Icons.chair_outlined),
      ('Arrive at Tate Modern', 'Step-free entrance', '0:18', Icons.place_rounded),
    ];
    return Column(
      children: [
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(steps[i].$4, size: 17, color: scheme.primary),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        steps[i].$1,
                        style: AppText.ui(
                          context,
                          size: 11.5,
                          weight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        steps[i].$2,
                        style: AppText.ui(
                          context,
                          size: 10,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  steps[i].$3,
                  style: AppText.mono(
                    context,
                    size: 9,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _BeforeCard extends StatelessWidget {
  const _BeforeCard();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: scheme.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shield_outlined,
              size: 17,
              color: scheme.primary,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Before you go',
                  style: AppText.ui(
                    context,
                    size: 11.5,
                    weight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Light rain until 15:00. The riverside stretch is exposed; the upper walkway has shelter.',
                  style: AppText.ui(
                    context,
                    size: 10.5,
                    color: scheme.onSurfaceVariant,
                    height: 1.4,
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

