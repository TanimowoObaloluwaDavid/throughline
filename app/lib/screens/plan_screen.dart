import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../widgets/place_cards.dart';
import '../widgets/route_mini_card.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/throughline_dock.dart';
import '../widgets/ui_controls.dart';

class PlanScreen extends StatelessWidget {
  const PlanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 128),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: RootHeader(
                      eyebrow: 'SAT 05 DEC  —  LONDON',
                      title: 'Plan a route',
                      padding: const EdgeInsets.only(top: 16, bottom: 16),
                      trailing: Semantics(
                        button: true,
                        label: 'Open profile',
                        child: Material(
                          color: scheme.inverseSurface,
                          shape: const CircleBorder(),
                          child: InkWell(
                            onTap: () => context.go('/you'),
                            customBorder: const CircleBorder(),
                            child: SizedBox(
                              width: 42,
                              height: 42,
                              child: Center(
                                child: Text(
                                  'AO',
                                  style: AppText.mono(
                                    context,
                                    size: 11,
                                    color: scheme.onInverseSurface,
                                    weight: FontWeight.w500,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _LocationRow(
                          onTap: () => context.go('/map'),
                        ),
                        const SizedBox(height: 14),
                        _SearchField(
                          onTap: () => context.go('/map'),
                        ),
                        const SizedBox(height: 12),
                        const _QuickRow(),
                        const SizedBox(height: 18),
                        _AccessSnapshot(
                          onTap: () => context.go('/alerts'),
                        ),
                        const SizedBox(height: 22),
                        SectionHeader(
                          title: 'Routes that work',
                          action: 'See all',
                          onAction: () => context.push('/options'),
                        ),
                        const SizedBox(height: 11),
                        SizedBox(
                          height: 207,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.only(right: 20),
                            itemCount: demoRoutes.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 11),
                            itemBuilder: (context, index) {
                              final route = demoRoutes[index];
                              return RouteMiniCard(
                                route: route,
                                onTap: () {
                                  context.push('/detail?route=${route.id}');
                                },
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 20),
                        SectionHeader(
                          title: 'Near you',
                          action: 'View map',
                          onAction: () => context.go('/map'),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 61,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.only(right: 20),
                            itemCount: homePlaces.length,
                            separatorBuilder: (_, _) => const SizedBox(width: 9),
                            itemBuilder: (context, index) {
                              final place = homePlaces[index];
                              return PlaceMiniCard(
                                place: place,
                                onTap: () => context.push('/place?id=${place.id}'),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 14),
                        _RecentRow(
                          place: nearbyPlaces.first,
                          onTap: () => context.push('/place?id=tate'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ThroughlineDock(current: DockDestination.plan),
          ),
        ],
      ),
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Current location, Bankside, SE1. Open map.',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.fromLTRB(2, 0, 2, 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: scheme.outlineVariant),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: scheme.primary, width: 1.5),
                  ),
                  child: Center(
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: scheme.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Current location',
                        style: AppText.ui(
                          context,
                          size: 12,
                          weight: FontWeight.w700,
                          height: 1.2,
                          color: scheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        'Bankside, SE1',
                        style: AppText.ui(
                          context,
                          size: 11,
                          height: 1.2,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Search for a destination',
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(13),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: SizedBox(
            height: 56,
            child: Row(
              children: [
                const SizedBox(width: 14),
                Icon(Icons.search_rounded, size: 19, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Where to?',
                    style: AppText.ui(
                      context,
                      size: 13.5,
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Container(
                  width: 31,
                  height: 31,
                  margin: const EdgeInsets.only(right: 9),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.mic_none_rounded,
                    size: 16,
                    color: scheme.onSurfaceVariant,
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

class _QuickRow extends StatelessWidget {
  const _QuickRow();

  @override
  Widget build(BuildContext context) {
    final items = <(String, IconData)>[
      ('Home', Icons.place_outlined),
      ('Work', Icons.schedule_rounded),
      ('Saved', Icons.bookmark_border_rounded),
      ('Nearby', Icons.layers_outlined),
    ];
    return Wrap(
      spacing: 7,
      runSpacing: 7,
      children: [
        for (final item in items)
          AppPill(
            label: item.$1,
            icon: item.$2,
            compact: true,
            onTap: () => showAppToast(context, '${item.$1} shortcut opened'),
          ),
      ],
    );
  }
}

class _AccessSnapshot extends StatelessWidget {
  const _AccessSnapshot({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Access snapshot. Light rain. Two lift outages nearby. '
          'Step-free routes available.',
      child: Material(
        color: scheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: scheme.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: scheme.secondary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: Text(
                          '14°',
                          style: AppText.ui(
                            context,
                            size: 14,
                            weight: FontWeight.w700,
                            color: scheme.onSecondary,
                            letterSpacing: -0.4,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Light rain',
                            style: AppText.ui(
                              context,
                              size: 12,
                              weight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                          Text(
                            'Sunset 16:42 · dry window at 14:00',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.ui(
                              context,
                              size: 10,
                              color: scheme.onSurfaceVariant,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    MonoLabel('Live', size: 8, color: scheme.primary),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Divider(color: scheme.outlineVariant),
                ),
                Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: scheme.errorContainer,
                        borderRadius: BorderRadius.circular(11),
                      ),
                      child: Icon(
                        Icons.elevator_outlined,
                        size: 19,
                        color: scheme.onErrorContainer,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '2 lift outages near you',
                            style: AppText.ui(
                              context,
                              size: 12,
                              weight: FontWeight.w700,
                              height: 1.3,
                            ),
                          ),
                          Text(
                            'Both have step-free alternatives',
                            style: AppText.ui(
                              context,
                              size: 10,
                              color: scheme.onSurfaceVariant,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 17,
                      color: scheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: scheme.onPrimaryContainer,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Step-free routes available',
                        style: AppText.ui(
                          context,
                          size: 10,
                          weight: FontWeight.w500,
                          color: scheme.onPrimaryContainer,
                        ),
                      ),
                    ],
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

class _RecentRow extends StatelessWidget {
  const _RecentRow({required this.place, required this.onTap});

  final PlaceSummary place;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: 'Recent destination, Tate Modern',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Container(
            margin: const EdgeInsets.only(top: 14),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: scheme.outlineVariant)),
            ),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.schedule_rounded,
                    size: 16,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tate Modern',
                        style: AppText.ui(
                          context,
                          size: 12,
                          weight: FontWeight.w700,
                          height: 1.3,
                        ),
                      ),
                      Text(
                        'Yesterday · Access 92',
                        style: AppText.ui(
                          context,
                          size: 9.5,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 17,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
