import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/alerts_screen.dart';
import '../screens/arrival_screen.dart';
import '../screens/map_screen.dart';
import '../screens/navigation_screen.dart';
import '../screens/options_screen.dart';
import '../screens/place_screen.dart';
import '../screens/plan_screen.dart';
import '../screens/plus_screen.dart';
import '../screens/report_screen.dart';
import '../screens/route_detail_screen.dart';
import '../screens/welcome_screen.dart';
import '../screens/you_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _page(state, const WelcomeScreen()),
    ),
    GoRoute(
      path: '/plan',
      pageBuilder: (context, state) => _page(state, const PlanScreen()),
    ),
    GoRoute(
      path: '/map',
      pageBuilder: (context, state) => _page(state, const MapScreen()),
    ),
    GoRoute(
      path: '/alerts',
      pageBuilder: (context, state) => _page(state, const AlertsScreen()),
    ),
    GoRoute(
      path: '/you',
      pageBuilder: (context, state) => _page(state, const YouScreen()),
    ),
    GoRoute(
      path: '/options',
      pageBuilder: (context, state) => _page(state, const OptionsScreen()),
    ),
    GoRoute(
      path: '/detail',
      pageBuilder: (context, state) {
        final routeId = state.uri.queryParameters['route'];
        return _page(state, RouteDetailScreen(routeId: routeId));
      },
    ),
    GoRoute(
      path: '/navigate',
      pageBuilder: (context, state) => _page(state, const NavigationScreen()),
    ),
    GoRoute(
      path: '/arrival',
      pageBuilder: (context, state) => _page(state, const ArrivalScreen()),
    ),
    GoRoute(
      path: '/place',
      pageBuilder: (context, state) {
        final id = state.uri.queryParameters['id'] ?? 'tate';
        return _page(state, PlaceScreen(placeId: id));
      },
    ),
    GoRoute(
      path: '/report',
      pageBuilder: (context, state) => _page(state, const ReportScreen()),
    ),
    GoRoute(
      path: '/plus',
      pageBuilder: (context, state) => _page(state, const PlusScreen()),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.route_outlined, size: 48),
            const SizedBox(height: 12),
            const Text('That route is off the map.'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.go('/'),
              child: const Text('Back to Throughline'),
            ),
          ],
        ),
      ),
    ),
  ),
);

Page<void> _page(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 240),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      final position = Tween<Offset>(
        begin: const Offset(0.025, 0),
        end: Offset.zero,
      ).animate(curved);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(position: position, child: child),
      );
    },
  );
}
