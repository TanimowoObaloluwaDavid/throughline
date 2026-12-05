import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
import '../widgets/throughline_map.dart';
import '../widgets/ui_controls.dart';

class NavigationScreen extends ConsumerStatefulWidget {
  const NavigationScreen({super.key});

  @override
  ConsumerState<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends ConsumerState<NavigationScreen> {
  bool _voiceOn = true;

  @override
  Widget build(BuildContext context) {
    final route = ref.watch(selectedRouteProvider);
    final scheme = Theme.of(context).colorScheme;
    final top = MediaQuery.paddingOf(context).top;

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 53,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ThroughlineMap(route: route.mapRoute),
                Positioned(
                  left: 18,
                  right: 18,
                  top: top + 12,
                  child: Row(
                    children: [
                      AppIconButton(
                        icon: AppIcons.forKey('close'),
                        tooltip: 'End navigation',
                        onPressed: () => context.go('/options'),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: scheme.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: scheme.outlineVariant),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                route.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppText.ui(
                                  context,
                                  size: 11.5,
                                  weight: FontWeight.w700,
                                  height: 1.25,
                                ),
                              ),
                              Text(
                                'GPS strong · 14:18',
                                style: AppText.mono(
                                  context,
                                  size: 7.5,
                                  color: scheme.onSurfaceVariant,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppIconButton(
                        icon: Icons.tune_rounded,
                        tooltip: 'Navigation settings',
                        onPressed: () => showAppToast(
                          context,
                          'Navigation settings opened',
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 18,
                  top: top + 62,
                  child: _SharingChip(
                    onManage: () =>
                        showAppToast(context, 'Live share opened'),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  top: top + 101,
                  child: _InstructionCard(
                    onRepeat: () => showAppToast(
                      context,
                      'Instruction repeated',
                    ),
                  ),
                ),
                Positioned(
                  left: 18,
                  right: 18,
                  bottom: 35,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: scheme.surface,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: scheme.outlineVariant),
                        ),
                        child: Text(
                          '50 m',
                          style: AppText.mono(
                            context,
                            size: 7.5,
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xB807141B),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              decoration: const BoxDecoration(
                                color: AppCover.signal,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              _voiceOn ? 'Voice on' : 'Voice off',
                              style: AppText.ui(
                                context,
                                size: 9,
                                weight: FontWeight.w500,
                                color: AppCover.paper,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 47,
            child: Container(
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: SafeArea(
                top: false,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SheetHandle(width: 38),
                      const SizedBox(height: 15),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const MonoLabel('CURRENT STEP', size: 8.5),
                                const SizedBox(height: 5),
                                Text(
                                  'Continue along the river path',
                                  style: AppText.ui(
                                    context,
                                    size: 16.5,
                                    weight: FontWeight.w700,
                                    height: 1.25,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  'Next: cross at Blackfriars signal · 120 m',
                                  style: AppText.ui(
                                    context,
                                    size: 10.5,
                                    color: scheme.onSurfaceVariant,
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '12',
                                style: AppText.mono(
                                  context,
                                  size: 28,
                                  color: scheme.onSurface,
                                  weight: FontWeight.w500,
                                  height: 1,
                                  letterSpacing: -1,
                                ),
                              ),
                              const MonoLabel('MIN', size: 7.5),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _ProgressTrack(value: 0.42),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          Text(
                            'Start 14:00',
                            style: AppText.mono(
                              context,
                              size: 7.5,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Arrive 14:30',
                            style: AppText.mono(
                              context,
                              size: 7.5,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          Expanded(
                            child: _NavAction(
                              icon: Icons.flag_outlined,
                              label: 'Report',
                              onTap: () => context.push('/report'),
                            ),
                          ),
                          Expanded(
                            child: _NavAction(
                              icon: Icons.help_outline_rounded,
                              label: 'Help',
                              onTap: () => showAppToast(
                                context,
                                'Help and safety opened',
                              ),
                            ),
                          ),
                          Expanded(
                            child: _NavAction(
                              icon: Icons.share_outlined,
                              label: 'Share',
                              onTap: () => showAppToast(
                                context,
                                'Live share opened',
                              ),
                            ),
                          ),
                          Expanded(
                            child: _NavAction(
                              icon: _voiceOn
                                  ? Icons.volume_up_rounded
                                  : Icons.volume_off_outlined,
                              label: 'Voice',
                              active: _voiceOn,
                              onTap: () {
                                setState(() => _voiceOn = !_voiceOn);
                                showAppToast(
                                  context,
                                  _voiceOn ? 'Voice on' : 'Voice off',
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      _BarrierRow(
                        onAvoid: () => showAppToast(
                          context,
                          'Rerouting around the works',
                        ),
                      ),
                      const SizedBox(height: 10),
                      _NextCard(),
                      const SizedBox(height: 8),
                      Center(
                        child: TextButton(
                          onPressed: () => context.push('/arrival'),
                          style: TextButton.styleFrom(
                            foregroundColor: scheme.primary,
                            minimumSize: const Size(160, 44),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "I've arrived",
                                style: AppText.ui(
                                  context,
                                  size: 12.5,
                                  weight: FontWeight.w700,
                                  color: scheme.primary,
                                ),
                              ),
                              const SizedBox(width: 3),
                              Icon(
                                Icons.chevron_right_rounded,
                                size: 18,
                                color: scheme.primary,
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
          ),
        ],
      ),
    );
  }
}

class _SharingChip extends StatelessWidget {
  const _SharingChip({required this.onManage});

  final VoidCallback onManage;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 6, 7, 6),
      decoration: BoxDecoration(
        color: const Color(0xB807141B),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppCover.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Color(0xFF6FCF97),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            'Sharing with Daniel',
            style: AppText.ui(
              context,
              size: 9.5,
              weight: FontWeight.w500,
              color: AppCover.paper,
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onManage,
            child: Text(
              'Manage',
              style: AppText.ui(
                context,
                size: 9.5,
                weight: FontWeight.w700,
                color: AppCover.signal,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }
}

class _InstructionCard extends StatelessWidget {
  const _InstructionCard({required this.onRepeat});

  final VoidCallback onRepeat;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outlineVariant),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.13),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: scheme.secondary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.subdirectory_arrow_right_rounded,
              size: 36,
              color: scheme.onSecondary,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MonoLabel('NEXT TURN', size: 8),
                const SizedBox(height: 3),
                Text.rich(
                  TextSpan(
                    text: 'Turn right in ',
                    style: AppText.ui(
                      context,
                      size: 21,
                      weight: FontWeight.w700,
                      height: 1.15,
                      letterSpacing: -0.35,
                    ),
                    children: [
                      TextSpan(
                        text: '40 m',
                        style: AppText.mono(
                          context,
                          size: 15,
                          weight: FontWeight.w600,
                          color: scheme.onSurface,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Step-free · pavement wide',
                  style: AppText.ui(
                    context,
                    size: 10.5,
                    weight: FontWeight.w700,
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onRepeat,
            tooltip: 'Repeat voice instruction',
            icon: Icon(
              Icons.volume_up_rounded,
              size: 21,
              color: scheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressTrack extends StatelessWidget {
  const _ProgressTrack({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final dot = constraints.maxWidth * value;
        return SizedBox(
          height: 8,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              Container(
                height: 4,
                decoration: BoxDecoration(
                  color: scheme.outlineVariant,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              FractionallySizedBox(
                widthFactor: value,
                child: Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              Positioned(
                left: dot - 4,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: scheme.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: scheme.surface, width: 2),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _NavAction extends StatelessWidget {
  const _NavAction({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Column(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: active ? scheme.primary : scheme.surfaceContainer,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: active ? scheme.primary : scheme.outlineVariant,
                ),
              ),
              child: Icon(
                icon,
                size: 20,
                color: active ? scheme.onPrimary : scheme.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: AppText.ui(
                context,
                size: 9.5,
                weight: FontWeight.w500,
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarrierRow extends StatelessWidget {
  const _BarrierRow({required this.onAvoid});

  final VoidCallback onAvoid;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(
              Icons.construction_rounded,
              size: 17,
              color: scheme.tertiary,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Pavement works 80 m ahead',
                  style: AppText.ui(
                    context,
                    size: 10.5,
                    weight: FontWeight.w700,
                  ),
                ),
                Text(
                  'Verified alternative ready',
                  style: AppText.ui(
                    context,
                    size: 9.5,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onAvoid,
            child: Text(
              'Avoid',
              style: AppText.ui(
                context,
                size: 10.5,
                weight: FontWeight.w700,
                color: scheme.primary,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ),
        ],
      ),
    );
  }
}

class _NextCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: scheme.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.directions_walk_rounded,
              size: 18,
              color: scheme.primary,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MonoLabel('NEXT UP', size: 7.5),
                Text(
                  'Cross at Blackfriars signal',
                  style: AppText.ui(
                    context,
                    size: 11,
                    weight: FontWeight.w700,
                  ),
                ),
                Text(
                  '120 m · step-free crossing',
                  style: AppText.ui(
                    context,
                    size: 9.5,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '0:07',
            style: AppText.mono(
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
