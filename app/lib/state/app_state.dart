import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/fixtures.dart';
import '../data/models.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('SharedPreferences was not provided'),
);

final themeModeProvider =
    NotifierProvider<ThemeModeController, ThemeMode>(ThemeModeController.new);

class ThemeModeController extends Notifier<ThemeMode> {
  static const _key = 'throughline.theme_mode';

  @override
  ThemeMode build() {
    final saved = ref.read(sharedPreferencesProvider).getString(_key);
    return switch (saved) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setString(
      _key,
      switch (mode) {
        ThemeMode.light => 'light',
        ThemeMode.dark => 'dark',
        ThemeMode.system => 'system',
      },
    );
  }
}

final selectedRouteIdProvider =
    StateProvider<String>((ref) => demoRoutes.first.id);

final selectedRouteProvider = Provider<RouteOption>((ref) {
  final id = ref.watch(selectedRouteIdProvider);
  return demoRoutes.firstWhere((route) => route.id == id);
});

final savedRouteIdsProvider = StateProvider<Set<String>>(
  (ref) => <String>{demoRoutes.first.id},
);

final savedPlaceIdsProvider = StateProvider<Set<String>>(
  (ref) => <String>{'tate'},
);

final selectedPlaceIdProvider = StateProvider<String>((ref) => 'tate');

RouteOption? routeById(String id) {
  for (final route in demoRoutes) {
    if (route.id == id) return route;
  }
  return null;
}

PlaceSummary? placeById(String id) {
  for (final place in nearbyPlaces) {
    if (place.id == id) return place;
  }
  return null;
}
