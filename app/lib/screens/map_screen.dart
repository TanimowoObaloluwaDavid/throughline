import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../data/models.dart';
import '../theme/app_theme.dart';
import '../widgets/place_cards.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/throughline_dock.dart';
import '../widgets/throughline_map.dart';
import '../widgets/ui_controls.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  int _filter = 0;
  static const _filters = ['All', 'Toilets', 'Benches', 'Lifts', 'Quiet'];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      backgroundColor: MapColors.of(context).background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final height = constraints.maxHeight;
          final width = constraints.maxWidth;
          return Stack(
            children: [
              const Positioned.fill(
                child: ThroughlineMap(route: MapRoute.a, labelSize: 3.0),
              ),
              _MapPin(
                left: width * 0.47,
                top: height * 0.40,
                icon: Icons.accessible_rounded,
                background: scheme.primary,
                foreground: scheme.onPrimary,
                label: 'Accessible toilet, 4 minutes away',
                onTap: () => context.push('/place?id=bankside-toilet'),
              ),
              _MapPin(
                left: width * 0.68,
                top: height * 0.32,
                icon: Icons.chair_outlined,
                background: scheme.secondary,
                foreground: scheme.onSecondary,
                label: 'Quiet café, 8 minutes away',
                onTap: () => context.push('/place?id=quiet-cafe'),
              ),
              _MapPin(
                left: width * 0.32,
                top: height * 0.55,
                icon: Icons.elevator_outlined,
                background: scheme.primaryContainer,
                foreground: scheme.onPrimaryContainer,
                label: 'Lift, verified',
                onTap: () => showAppToast(context, 'Lift verified 4 min ago'),
              ),
              _MapMe(
                left: width * 0.57 - 9,
                top: height * 0.52 - 9,
              ),
              Positioned(
                left: 18,
                right: 18,
                top: top + 12,
                child: Row(
                  children: [
                    Expanded(
                      child: _MapSearch(
                        onTap: () => showAppToast(context, 'Search this area'),
                      ),
                    ),
                    const SizedBox(width: 8),
                    AppIconButton(
                      icon: Icons.tune_rounded,
                      tooltip: 'Filters',
                      size: 52,
                      onPressed: () => _showFilters(context),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 18,
                top: top + 78,
                child: Column(
                  children: [
                    AppIconButton(
                      icon: Icons.my_location_rounded,
                      tooltip: 'Locate me',
                      size: 46,
                      onPressed: () => showAppToast(
                        context,
                        'Centred on Bankside',
                      ),
                    ),
                    const SizedBox(height: 8),
                    AppIconButton(
                      icon: Icons.layers_outlined,
                      tooltip: 'Map layers',
                      size: 46,
                      onPressed: () => showAppToast(
                        context,
                        'Access layers opened',
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 18,
                bottom: height * 0.58,
                child: _ReportFab(
                  onTap: () => context.push('/report'),
                ),
              ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 92,
                child: _MapSheet(
                  filter: _filter,
                  filters: _filters,
                  onFilter: (value) => setState(() => _filter = value),
                  maxHeight: height * 0.45,
                ),
              ),
              const Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ThroughlineDock(current: DockDestination.map),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _showFilters(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      builder: (context) {
        final scheme = Theme.of(context).colorScheme;
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SheetHandle(),
                const SizedBox(height: 18),
                Text(
                  'Map layers',
                  style: AppText.display(context, size: 28),
                ),
                const SizedBox(height: 6),
                Text(
                  'Show what matters for the way you move.',
                  style: AppText.ui(
                    context,
                    size: 12,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    for (final label in [
                      'Step-free',
                      'Working lifts',
                      'Accessible toilets',
                      'Benches',
                      'Low sensory',
                      'Lighting',
                    ])
                      AppPill(
                        label: label,
                        selected: label == 'Step-free',
                        tone: label == 'Step-free' ? PillTone.teal : PillTone.neutral,
                        onTap: () {},
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                AppButton(
                  label: 'Apply layers',
                  onPressed: () {
                    Navigator.of(context).pop();
                    showAppToast(context, 'Access layers applied');
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MapSearch extends StatelessWidget {
  const _MapSearch({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 52,
          child: Row(
            children: [
              const SizedBox(width: 14),
              Icon(Icons.search_rounded, size: 19, color: scheme.onSurface),
              const SizedBox(width: 9),
              Text(
                'Search this area',
                style: AppText.ui(context, size: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  const _MapPin({
    required this.left,
    required this.top,
    required this.icon,
    required this.background,
    required this.foreground,
    required this.label,
    required this.onTap,
  });

  final double left;
  final double top;
  final IconData icon;
  final Color background;
  final Color foreground;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left - 19,
      top: top - 19,
      child: Semantics(
        button: true,
        label: label,
        child: GestureDetector(
          onTap: onTap,
          child: Transform.rotate(
            angle: -0.785398,
            child: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: background,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(19),
                  topRight: Radius.circular(19),
                  bottomRight: Radius.circular(19),
                  bottomLeft: Radius.circular(4),
                ),
                border: Border.all(
                  color: Theme.of(context).colorScheme.surface,
                  width: 2,
                ),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x260B1F2A),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Transform.rotate(
                angle: 0.785398,
                child: Icon(icon, size: 18, color: foreground),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MapMe extends StatelessWidget {
  const _MapMe({required this.left, required this.top});

  final double left;
  final double top;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Positioned(
      left: left,
      top: top,
      child: Semantics(
        label: 'Your location',
        child: Container(
          width: 18,
          height: 18,
          decoration: BoxDecoration(
            color: scheme.primary,
            shape: BoxShape.circle,
            border: Border.all(color: scheme.surface, width: 3),
            boxShadow: [
              BoxShadow(
                color: scheme.primary.withValues(alpha: 0.22),
                blurRadius: 0,
                spreadRadius: 7,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReportFab extends StatelessWidget {
  const _ReportFab({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: scheme.tertiary.withValues(alpha: 0.7)),
      ),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
          child: SizedBox(
            height: 42,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.flag_outlined, size: 16, color: scheme.tertiary),
                const SizedBox(width: 6),
                Text(
                  'Report',
                  style: AppText.ui(
                    context,
                    size: 12,
                    weight: FontWeight.w700,
                    color: scheme.tertiary,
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

class _MapSheet extends StatelessWidget {
  const _MapSheet({
    required this.filter,
    required this.filters,
    required this.onFilter,
    required this.maxHeight,
  });

  final int filter;
  final List<String> filters;
  final ValueChanged<int> onFilter;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Container(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: scheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.15),
              blurRadius: 28,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SheetHandle(width: 38),
              const SizedBox(height: 13),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MonoLabel('WITHIN 800 M', size: 8.5),
                        const SizedBox(height: 1),
                        Text(
                          'Nearby',
                          style: AppText.display(
                            context,
                            size: 27,
                            height: 1,
                            letterSpacing: -0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const MonoLabel('24 PLACES', size: 8),
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 31,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: filters.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (context, index) {
                    final selected = index == filter;
                    return AppPill(
                      label: filters[index],
                      selected: selected,
                      compact: true,
                      onTap: () => onFilter(index),
                    );
                  },
                ),
              ),
              const SizedBox(height: 5),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Column(
                    children: [
                      for (var i = 0; i < nearbyPlaces.take(2).length; i++) ...[
                        if (i > 0) Hairline(),
                        PlaceMapRow(
                          place: nearbyPlaces[i],
                          showMap: i == 0,
                          onTap: () => context.push(
                            '/place?id=${nearbyPlaces[i].id}',
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
