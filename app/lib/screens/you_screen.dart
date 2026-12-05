import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/throughline_dock.dart';
import '../widgets/ui_controls.dart';

class YouScreen extends ConsumerWidget {
  const YouScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                      eyebrow: 'TRUST CENTRE',
                      title: 'You',
                      padding: const EdgeInsets.only(top: 16, bottom: 16),
                      trailing: AppIconButton(
                        icon: Icons.tune_rounded,
                        tooltip: 'Settings',
                        onPressed: () => _showSettings(context),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _ProfileCard(
                          onEdit: () =>
                              showAppToast(context, 'Edit profile'),
                        ),
                        const SizedBox(height: 12),
                        _AccessSummary(
                          onEdit: () => showAppToast(
                            context,
                            'Edit access profile',
                          ),
                        ),
                        const SizedBox(height: 18),
                        _SettingsSection(
                          label: 'ACCESS',
                          rows: [
                            _SettingsRow(
                              icon: AppIcons.forKey('user'),
                              title: 'Access profiles',
                              subtitle: '1 primary · 1 additional',
                              onTap: () => showAppToast(
                                context,
                                'Access profiles opened',
                              ),
                            ),
                            _SettingsRow(
                              icon: AppIcons.forKey('audio'),
                              title: 'Guidance',
                              subtitle: 'Voice on · haptics strong',
                              onTap: () => showAppToast(
                                context,
                                'Guidance settings opened',
                              ),
                            ),
                            _SettingsRow(
                              icon: AppIcons.forKey('bookmark'),
                              title: 'Saved routes and places',
                              subtitle: '8 saved · 2 offline packs',
                              onTap: () => showAppToast(
                                context,
                                'Saved routes and places opened',
                              ),
                            ),
                          ],
                        ),
                        _SettingsSection(
                          label: 'TRUST & SAFETY',
                          rows: [
                            _SettingsRow(
                              icon: AppIcons.forKey('shield'),
                              title: 'Trusted contacts',
                              subtitle: 'Daniel · consent active',
                              onTap: () => showAppToast(
                                context,
                                'Trusted contacts opened',
                              ),
                            ),
                            _SettingsRow(
                              icon: AppIcons.forKey('plus'),
                              title: 'Subscription',
                              subtitle: 'Plus · renews 4 Jun 2027',
                              onTap: () => context.push('/plus'),
                            ),
                            _SettingsRow(
                              icon: AppIcons.forKey('lock'),
                              title: 'Privacy and data',
                              subtitle: 'Location history off',
                              onTap: () => showAppToast(
                                context,
                                'Privacy and data opened',
                              ),
                            ),
                          ],
                        ),
                        _SettingsSection(
                          label: 'APP',
                          rows: [
                            _SettingsRow(
                              icon: Icons.lightbulb_outline_rounded,
                              title: 'Accessibility',
                              subtitle: 'Text size · contrast · motion',
                              onTap: () => showAppToast(
                                context,
                                'Accessibility settings opened',
                              ),
                            ),
                            _SettingsRow(
                              icon: AppIcons.forKey('help'),
                              title: 'Help and support',
                              subtitle: 'FAQ · contact · report a problem',
                              onTap: () => showAppToast(
                                context,
                                'Help and support opened',
                              ),
                            ),
                            _SettingsRow(
                              icon: AppIcons.forKey('info'),
                              title: 'About',
                              subtitle: 'Version 0.1 · terms · privacy',
                              onTap: () => showAppToast(
                                context,
                                'About Throughline',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            'THROUGHLINE 0.1 — LONDON PILOT',
                            style: AppText.mono(
                              context,
                              size: 7.5,
                              color: scheme.onSurfaceVariant,
                              letterSpacing: 0.7,
                            ),
                          ),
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
            child: ThroughlineDock(current: DockDestination.you),
          ),
        ],
      ),
    );
  }

  Future<void> _showSettings(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      builder: (context) => const _SettingsSheet(),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({required this.onEdit});

  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: scheme.inverseSurface,
              shape: BoxShape.circle,
              border: Border.all(color: scheme.secondary, width: 2),
            ),
            child: Center(
              child: Text(
                'AO',
                style: AppText.mono(
                  context,
                  size: 12,
                  color: scheme.onInverseSurface,
                  weight: FontWeight.w500,
                  letterSpacing: 0.4,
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
                  'Amara Okafor',
                  style: AppText.ui(
                    context,
                    size: 16,
                    weight: FontWeight.w700,
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  'London · Member since 2025',
                  style: AppText.ui(
                    context,
                    size: 10,
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'PLUS MEMBER',
                    style: AppText.mono(
                      context,
                      size: 6.5,
                      color: scheme.onSecondaryContainer,
                      weight: FontWeight.w600,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          AppIconButton(
            icon: Icons.edit_outlined,
            tooltip: 'Edit profile',
            size: 36,
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}

class _AccessSummary extends StatelessWidget {
  const _AccessSummary({required this.onEdit});

  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR PRIMARY ACCESS PROFILE',
                  style: AppText.mono(
                    context,
                    size: 7.5,
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.7),
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Power wheelchair',
                  style: AppText.ui(
                    context,
                    size: 16,
                    weight: FontWeight.w700,
                    color: scheme.onPrimaryContainer,
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  'Step-free · low sensory · max gradient 8%',
                  style: AppText.ui(
                    context,
                    size: 10,
                    color: scheme.onPrimaryContainer.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: onEdit,
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                'Edit',
                style: AppText.ui(
                  context,
                  size: 11,
                  weight: FontWeight.w700,
                  color: scheme.onPrimaryContainer,
                ).copyWith(decoration: TextDecoration.underline),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.label, required this.rows});

  final String label;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MonoLabel(label, size: 8.5),
          const SizedBox(height: 3),
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              children: [
                for (var i = 0; i < rows.length; i++) ...[
                  rows[i],
                  if (i != rows.length - 1)
                    Divider(
                      height: 1,
                      color: scheme.outlineVariant,
                    ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: '$title, $subtitle',
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 33,
                  height: 33,
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(icon, size: 17, color: scheme.primary),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppText.ui(
                          context,
                          size: 12,
                          weight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                      Text(
                        subtitle,
                        style: AppText.ui(
                          context,
                          size: 9.5,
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
          ),
        ),
      ),
    );
  }
}

class _SettingsSheet extends ConsumerWidget {
  const _SettingsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final mode = ref.watch(themeModeProvider);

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
              'Settings',
              style: AppText.display(
                context,
                size: 30,
                height: 1,
                letterSpacing: -0.9,
              ),
            ),
            const SizedBox(height: 18),
            const MonoLabel('APPEARANCE', size: 8.5),
            const SizedBox(height: 7),
            Container(
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLowest,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: scheme.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _ThemeOption(
                    label: 'Light',
                    icon: Icons.light_mode_outlined,
                    selected: mode == ThemeMode.light,
                    onTap: () => ref
                        .read(themeModeProvider.notifier)
                        .setMode(ThemeMode.light),
                  ),
                  Divider(
                    height: 1,
                    indent: 16,
                    color: scheme.outlineVariant,
                  ),
                  _ThemeOption(
                    label: 'Dark',
                    icon: Icons.dark_mode_outlined,
                    selected: mode == ThemeMode.dark,
                    onTap: () => ref
                        .read(themeModeProvider.notifier)
                        .setMode(ThemeMode.dark),
                  ),
                  Divider(
                    height: 1,
                    indent: 16,
                    color: scheme.outlineVariant,
                  ),
                  _ThemeOption(
                    label: 'Use system setting',
                    icon: Icons.brightness_auto_outlined,
                    selected: mode == ThemeMode.system,
                    onTap: () => ref
                        .read(themeModeProvider.notifier)
                        .setMode(ThemeMode.system),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            InfoBanner(
              icon: Icons.shield_outlined,
              text:
                  'Your appearance choice stays on this device. Throughline never sells your location data.',
            ),
          ],
        ),
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  const _ThemeOption({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(icon, size: 19, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    label,
                    style: AppText.ui(
                      context,
                      size: 12.5,
                      weight: FontWeight.w500,
                      color: scheme.onSurface,
                    ),
                  ),
                ),
                if (selected)
                  Icon(
                    Icons.check_circle_rounded,
                    size: 19,
                    color: scheme.primary,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
