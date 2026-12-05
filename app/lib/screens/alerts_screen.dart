import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/fixtures.dart';
import '../theme/app_theme.dart';
import '../widgets/alert_card.dart';
import '../widgets/screen_chrome.dart';
import '../widgets/throughline_dock.dart';
import '../widgets/ui_controls.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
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
                      eyebrow: 'LIVE ACCESS INTELLIGENCE',
                      title: 'Alerts',
                      padding: const EdgeInsets.only(top: 16, bottom: 16),
                      trailing: AppIconButton(
                        icon: Icons.tune_rounded,
                        tooltip: 'Filter alerts',
                        onPressed: () =>
                            showAppToast(context, 'Alert filters opened'),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SegmentedTabs(
                          labels: const ['Nearby', 'Saved routes'],
                          selectedIndex: _tab,
                          onChanged: (value) => setState(() => _tab = value),
                        ),
                        const SizedBox(height: 16),
                        if (_tab == 0) const _NearbyAlerts() else const _SavedAlerts(),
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
            child: ThroughlineDock(current: DockDestination.alerts),
          ),
        ],
      ),
    );
  }
}

class _NearbyAlerts extends StatelessWidget {
  const _NearbyAlerts();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppCover.ink,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: AppCover.signal,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: scheme.secondary.withValues(alpha: 0.35),
                      blurRadius: 0,
                      spreadRadius: 4,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '3 verified alerts within 2 km',
                      style: AppText.ui(
                        context,
                        size: 11.5,
                        weight: FontWeight.w700,
                        color: AppCover.paper,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'All have a step-free alternative',
                      style: AppText.ui(
                        context,
                        size: 9.5,
                        color: AppCover.paper.withValues(alpha: 0.72),
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'UPDATED 2 MIN',
                style: AppText.mono(
                  context,
                  size: 7.5,
                  color: AppCover.signal,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (var i = 0; i < demoAlerts.length; i++) ...[
          AlertCard(
            alert: demoAlerts[i],
            onAction: () => context.push('/options'),
            onConfirm: () => showAppToast(
              context,
              'Thanks — confirmation added',
            ),
          ),
          if (i != demoAlerts.length - 1) const SizedBox(height: 11),
        ],
        const SizedBox(height: 6),
        Center(
          child: Text(
            'Alerts are verified by two independent people before they go live.',
            textAlign: TextAlign.center,
            style: AppText.ui(
              context,
              size: 9.5,
              color: scheme.onSurfaceVariant,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}

class _SavedAlerts extends StatelessWidget {
  const _SavedAlerts();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const EmptyState(
          icon: Icons.check_circle_outline_rounded,
          title: 'Your saved routes are clear',
          body:
              'No barriers on the routes you follow. We will notify you the moment something changes.',
        ),
        const SizedBox(height: 18),
        Text(
          'Saved routes',
          style: AppText.ui(
            context,
            size: 17,
            weight: FontWeight.w700,
            letterSpacing: -0.25,
          ),
        ),
        const SizedBox(height: 8),
        for (final route in demoRoutes.take(2)) ...[
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: scheme.outlineVariant),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.alt_route_rounded,
                    size: 18,
                    color: scheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        route.title,
                        style: AppText.ui(
                          context,
                          size: 12.5,
                          weight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        route.meta,
                        style: AppText.ui(
                          context,
                          size: 10,
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.check_rounded,
                  size: 16,
                  color: scheme.primary,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
