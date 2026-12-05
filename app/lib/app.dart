import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router/app_router.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';
import 'widgets/app_frame.dart';

class ThroughlineApp extends ConsumerWidget {
  const ThroughlineApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return MaterialApp.router(
      title: 'Throughline',
      debugShowCheckedModeBanner: false,
      theme: ThroughlineTheme.light(),
      darkTheme: ThroughlineTheme.dark(),
      themeMode: mode,
      themeAnimationDuration: const Duration(milliseconds: 260),
      themeAnimationCurve: Curves.easeOut,
      routerConfig: appRouter,
      scrollBehavior: const _ThroughlineScrollBehavior(),
      builder: (context, child) {
        return AppFrame(child: child ?? const SizedBox.shrink());
      },
    );
  }
}

class _ThroughlineScrollBehavior extends MaterialScrollBehavior {
  const _ThroughlineScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) {
    return child;
  }
}
