import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/app_theme.dart';

enum DockDestination { plan, map, alerts, you }

class ThroughlineDock extends StatelessWidget {
  const ThroughlineDock({
    super.key,
    required this.current,
    this.onSelected,
  });

  final DockDestination current;
  final ValueChanged<DockDestination>? onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: scheme.outlineVariant),
          boxShadow: [
            BoxShadow(
              color: scheme.shadow.withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: DockDestination.values.map((destination) {
            return Expanded(
              child: _DockItem(
                destination: destination,
                active: destination == current,
                onTap: () {
                  if (onSelected != null) {
                    onSelected!(destination);
                    return;
                  }
                  final route = switch (destination) {
                    DockDestination.plan => '/plan',
                    DockDestination.map => '/map',
                    DockDestination.alerts => '/alerts',
                    DockDestination.you => '/you',
                  };
                  context.go(route);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem({
    required this.destination,
    required this.active,
    required this.onTap,
  });

  final DockDestination destination;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final (label, icon) = switch (destination) {
      DockDestination.plan => ('Plan', Icons.alt_route_rounded),
      DockDestination.map => ('Map', Icons.map_outlined),
      DockDestination.alerts => ('Alerts', Icons.notifications_none_rounded),
      DockDestination.you => ('You', Icons.person_outline_rounded),
    };

    return Semantics(
      button: true,
      selected: active,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: active ? scheme.primaryContainer : Colors.transparent,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Icon(
                      icon,
                      size: 22,
                      color: active ? scheme.onPrimaryContainer : scheme.onSurfaceVariant,
                    ),
                    if (destination == DockDestination.alerts)
                      Positioned(
                        right: -3,
                        top: -2,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: scheme.tertiary,
                            shape: BoxShape.circle,
                            border: Border.all(color: scheme.surface, width: 1.2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: AppText.ui(
                    context,
                    size: 10.5,
                    weight: FontWeight.w700,
                    color: active ? scheme.onPrimaryContainer : scheme.onSurfaceVariant,
                    height: 1.1,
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
