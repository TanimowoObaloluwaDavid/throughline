import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/throughline_map.dart';
import '../widgets/ui_controls.dart';

class ArrivalScreen extends ConsumerStatefulWidget {
  const ArrivalScreen({super.key});

  @override
  ConsumerState<ArrivalScreen> createState() => _ArrivalScreenState();
}

class _ArrivalScreenState extends ConsumerState<ArrivalScreen> {
  int? _verification;

  @override
  Widget build(BuildContext context) {
    final route = ref.watch(selectedRouteProvider);
    final savedIds = ref.watch(savedRouteIdsProvider);
    final saved = savedIds.contains(route.id);
    final scheme = Theme.of(context).colorScheme;
    final top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            height: 266,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ThroughlineMap(route: route.mapRoute),
                Positioned(
                  left: 18,
                  top: top + 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: Text(
                      '14:30  ·  TATE MODERN',
                      style: AppText.mono(
                        context,
                        size: 8,
                        color: scheme.onSurfaceVariant,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 18,
                  top: top + 12,
                  child: AppIconButton(
                    icon: Icons.close_rounded,
                    tooltip: 'Close arrival',
                    onPressed: () => context.go('/plan'),
                  ),
                ),
                Align(
                  alignment: const Alignment(0, 0.12),
                  child: Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: scheme.surface, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: scheme.primary.withValues(alpha: 0.16),
                          blurRadius: 0,
                          spreadRadius: 8,
                        ),
                      ],
                    ),
                    child: Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: scheme.secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -24),
              child: Container(
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerLowest,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(28),
                  ),
                  border: Border(top: BorderSide(color: scheme.outlineVariant)),
                ),
                child: SafeArea(
                  top: false,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(22, 8, 22, 18),
                    child: Column(
                      children: [
                        const SheetHandle(width: 38),
                        const SizedBox(height: 18),
                        Container(
                          width: 54,
                          height: 54,
                          decoration: BoxDecoration(
                            color: scheme.primary,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: scheme.primaryContainer,
                                blurRadius: 0,
                                spreadRadius: 7,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            size: 25,
                            color: scheme.onPrimary,
                          ),
                        ),
                        const SizedBox(height: 15),
                        const MonoLabel('ROUTE COMPLETE', size: 9),
                        const SizedBox(height: 5),
                        Text(
                          "You're here.",
                          style: AppText.display(
                            context,
                            size: 40,
                            height: 1,
                            letterSpacing: -1.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Tate Modern · Bankside',
                          style: AppText.ui(
                            context,
                            size: 13,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(color: scheme.outlineVariant),
                              bottom: BorderSide(color: scheme.outlineVariant),
                            ),
                          ),
                          child: Row(
                            children: [
                              for (final item in [
                                '18 min',
                                '1.4 km',
                                '1 lift',
                              ]) ...[
                                Text(
                                  item,
                                  style: AppText.mono(
                                    context,
                                    size: 8.5,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                                Container(
                                  width: 2,
                                  height: 2,
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: scheme.outline,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ],
                              Text(
                                'Access 94',
                                style: AppText.mono(
                                  context,
                                  size: 8.5,
                                  weight: FontWeight.w600,
                                  color: scheme.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Was the route step-free today?',
                              style: AppText.ui(
                                context,
                                size: 14,
                                weight: FontWeight.w700,
                                letterSpacing: -0.2,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'One tap keeps the map honest for the next person.',
                              style: AppText.ui(
                                context,
                                size: 10.5,
                                color: scheme.onSurfaceVariant,
                                height: 1.4,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                for (var i = 0; i < 3; i++) ...[
                                  Expanded(
                                    child: _VerifyChoice(
                                      label: ['Yes', 'Mostly', 'No'][i],
                                      selected: _verification == i,
                                      onTap: () =>
                                          setState(() => _verification = i),
                                    ),
                                  ),
                                  if (i < 2) const SizedBox(width: 7),
                                ],
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            border: Border(
                              top: BorderSide(color: scheme.outlineVariant),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Save this route',
                                      style: AppText.ui(
                                        context,
                                        size: 11.5,
                                        weight: FontWeight.w700,
                                      ),
                                    ),
                                    Text(
                                      'For offline and quick return',
                                      style: AppText.ui(
                                        context,
                                        size: 9.5,
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: saved,
                                activeThumbColor: scheme.onPrimary,
                                activeTrackColor: scheme.primary,
                                inactiveThumbColor: scheme.onSurfaceVariant,
                                inactiveTrackColor: scheme.surfaceContainer,
                                onChanged: (value) {
                                  final next = <String>{...savedIds};
                                  if (value) {
                                    next.add(route.id);
                                  } else {
                                    next.remove(route.id);
                                  }
                                  ref
                                          .read(savedRouteIdsProvider.notifier)
                                          .state =
                                      next;
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        AppButton(
                          label: 'Done',
                          onPressed: () => context.go('/plan'),
                        ),
                        const SizedBox(height: 7),
                        Wrap(
                          alignment: WrapAlignment.start,
                          spacing: 16,
                          runSpacing: 4,
                          children: [
                            _ArrivalLink(
                              icon: Icons.accessible_rounded,
                              label: 'Accessible toilet nearby',
                              onTap: () => showAppToast(
                                context,
                                'Nearest accessible toilet: 2 min',
                              ),
                            ),
                            _ArrivalLink(
                              icon: Icons.chair_outlined,
                              label: 'Find a seat',
                              onTap: () =>
                                  showAppToast(context, 'Nearest bench: 1 min'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _VerifyChoice extends StatelessWidget {
  const _VerifyChoice({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: selected ? scheme.primary : scheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(9),
          side: BorderSide(
            color: selected ? scheme.primary : scheme.outlineVariant,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: AppText.ui(
                context,
                size: 11.5,
                weight: FontWeight.w700,
                color: selected ? scheme.onPrimary : scheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ArrivalLink extends StatelessWidget {
  const _ArrivalLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 7),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: scheme.primary),
            const SizedBox(width: 5),
            Text(
              label,
              style: AppText.ui(
                context,
                size: 9.5,
                color: scheme.primary,
                weight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
