import 'package:flutter/material.dart';

abstract final class AppRadius {
  static const double control = 12;
  static const double chip = 999;
  static const double card = 18;
  static const double sheet = 28;
  static const double phone = 48;
}

abstract final class AppCover {
  static const ink = Color(0xFF0B1F2A);
  static const paper = Color(0xFFF7F3EA);
  static const teal = Color(0xFF0E6B6B);
  static const tealDeep = Color(0xFF084C4C);
  static const signal = Color(0xFFF2C94C);
  static const muted = Color(0xA6F7F3EA);
  static const line = Color(0x29F7F3EA);
}

/// Colours that a generic Material ColorScheme does not carry.
@immutable
class MapColors extends ThemeExtension<MapColors> {
  const MapColors({
    required this.shell,
    required this.background,
    required this.grid,
    required this.park,
    required this.water,
    required this.building,
    required this.buildingEdge,
    required this.roadMajor,
    required this.roadMinor,
    required this.label,
    required this.routeShadow,
    required this.routeMain,
    required this.routeInner,
    required this.routeOrigin,
    required this.routeOriginCore,
    required this.routeEnd,
    required this.routeEndCore,
  });

  final Color shell;
  final Color background;
  final Color grid;
  final Color park;
  final Color water;
  final Color building;
  final Color buildingEdge;
  final Color roadMajor;
  final Color roadMinor;
  final Color label;
  final Color routeShadow;
  final Color routeMain;
  final Color routeInner;
  final Color routeOrigin;
  final Color routeOriginCore;
  final Color routeEnd;
  final Color routeEndCore;

  static const light = MapColors(
    shell: Color(0xFFE8E1D2),
    background: Color(0xFFF1EBDD),
    grid: Color(0x0E0B1F2A),
    park: Color(0xFFD5E4D2),
    water: Color(0xFFC9DFDD),
    building: Color(0xFFEAE2D2),
    buildingEdge: Color(0xFFCCC2AE),
    roadMajor: Color(0xFFFFFDF8),
    roadMinor: Color(0xFFF9F4E9),
    label: Color(0xFF7E877F),
    routeShadow: Color(0x240B1F2A),
    routeMain: Color(0xFF0E6B6B),
    routeInner: Color(0xFFF2C94C),
    routeOrigin: Color(0xFF0B1F2A),
    routeOriginCore: Color(0xFFF7F3EA),
    routeEnd: Color(0xFFF2C94C),
    routeEndCore: Color(0xFF0B1F2A),
  );

  static const dark = MapColors(
    shell: Color(0xFF071117),
    background: Color(0xFF0A1C24),
    grid: Color(0x0BF4EFE5),
    park: Color(0xFF12352F),
    water: Color(0xFF0E2D33),
    building: Color(0xFF112933),
    buildingEdge: Color(0xFF203E48),
    roadMajor: Color(0xFF1B3842),
    roadMinor: Color(0xFF142F38),
    label: Color(0xFF6E8B8A),
    routeShadow: Color(0x47000000),
    routeMain: Color(0xFF6FB7B4),
    routeInner: Color(0xFFF2C94C),
    routeOrigin: Color(0xFFF4EFE5),
    routeOriginCore: Color(0xFF07141B),
    routeEnd: Color(0xFFF2C94C),
    routeEndCore: Color(0xFF07141B),
  );

  static MapColors of(BuildContext context) =>
      Theme.of(context).extension<MapColors>()!;

  @override
  MapColors copyWith({
    Color? shell,
    Color? background,
    Color? grid,
    Color? park,
    Color? water,
    Color? building,
    Color? buildingEdge,
    Color? roadMajor,
    Color? roadMinor,
    Color? label,
    Color? routeShadow,
    Color? routeMain,
    Color? routeInner,
    Color? routeOrigin,
    Color? routeOriginCore,
    Color? routeEnd,
    Color? routeEndCore,
  }) {
    return MapColors(
      shell: shell ?? this.shell,
      background: background ?? this.background,
      grid: grid ?? this.grid,
      park: park ?? this.park,
      water: water ?? this.water,
      building: building ?? this.building,
      buildingEdge: buildingEdge ?? this.buildingEdge,
      roadMajor: roadMajor ?? this.roadMajor,
      roadMinor: roadMinor ?? this.roadMinor,
      label: label ?? this.label,
      routeShadow: routeShadow ?? this.routeShadow,
      routeMain: routeMain ?? this.routeMain,
      routeInner: routeInner ?? this.routeInner,
      routeOrigin: routeOrigin ?? this.routeOrigin,
      routeOriginCore: routeOriginCore ?? this.routeOriginCore,
      routeEnd: routeEnd ?? this.routeEnd,
      routeEndCore: routeEndCore ?? this.routeEndCore,
    );
  }

  @override
  MapColors lerp(covariant MapColors? other, double t) {
    if (other == null) return this;
    return MapColors(
      shell: Color.lerp(shell, other.shell, t)!,
      background: Color.lerp(background, other.background, t)!,
      grid: Color.lerp(grid, other.grid, t)!,
      park: Color.lerp(park, other.park, t)!,
      water: Color.lerp(water, other.water, t)!,
      building: Color.lerp(building, other.building, t)!,
      buildingEdge: Color.lerp(buildingEdge, other.buildingEdge, t)!,
      roadMajor: Color.lerp(roadMajor, other.roadMajor, t)!,
      roadMinor: Color.lerp(roadMinor, other.roadMinor, t)!,
      label: Color.lerp(label, other.label, t)!,
      routeShadow: Color.lerp(routeShadow, other.routeShadow, t)!,
      routeMain: Color.lerp(routeMain, other.routeMain, t)!,
      routeInner: Color.lerp(routeInner, other.routeInner, t)!,
      routeOrigin: Color.lerp(routeOrigin, other.routeOrigin, t)!,
      routeOriginCore: Color.lerp(routeOriginCore, other.routeOriginCore, t)!,
      routeEnd: Color.lerp(routeEnd, other.routeEnd, t)!,
      routeEndCore: Color.lerp(routeEndCore, other.routeEndCore, t)!,
    );
  }
}

abstract final class ThroughlineTheme {
  static const _teal = Color(0xFF0E6B6B);
  static const _tealDeep = Color(0xFF084C4C);
  static const _tealSoft = Color(0xFFE3F0EE);
  static const _signal = Color(0xFFF2C94C);
  static const _signalDeep = Color(0xFFC99A16);
  static const _signalSoft = Color(0xFFFBF1C9);
  static const _coral = Color(0xFFD95D39);
  static const _coralDeep = Color(0xFFA63D22);
  static const _coralSoft = Color(0xFFFAE8E1);
  static const _ink = Color(0xFF0B1F2A);
  static const _paper = Color(0xFFF7F3EA);
  static const _surface = Color(0xFFFFFFFF);
  static const _raised = Color(0xFFF0EADD);
  static const _muted = Color(0xFF5A6A72);
  static const _line = Color(0xFFD8D2C4);
  static const _lineStrong = Color(0xFFB9B09D);

  static const _darkTeal = Color(0xFF6FB7B4);
  static const _darkTealDeep = Color(0xFF9BD2CF);
  static const _darkTealSoft = Color(0xFF13363B);
  static const _darkCoral = Color(0xFFF08A6A);
  static const _darkCoralDeep = Color(0xFFFFAB90);
  static const _darkCoralSoft = Color(0xFF3A211D);
  static const _darkCanvas = Color(0xFF07141B);
  static const _darkSurface = Color(0xFF0E222C);
  static const _darkRaised = Color(0xFF16313C);
  static const _darkInk = Color(0xFFF4EFE5);
  static const _darkMuted = Color(0xFFA8B4B7);
  static const _darkLine = Color(0xFF28424B);
  static const _darkLineStrong = Color(0xFF3C5A64);

  static ThemeData light() => _build(Brightness.light);
  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: dark ? _darkTeal : _teal,
      onPrimary: dark ? _darkCanvas : Colors.white,
      primaryContainer: dark ? _darkTealSoft : _tealSoft,
      onPrimaryContainer: dark ? _darkTealDeep : _tealDeep,
      secondary: _signal,
      onSecondary: _ink,
      secondaryContainer: dark ? const Color(0xFF3C3317) : _signalSoft,
      onSecondaryContainer: dark ? const Color(0xFFE4B62B) : _signalDeep,
      tertiary: dark ? _darkCoral : _coral,
      onTertiary: dark ? _darkCanvas : Colors.white,
      tertiaryContainer: dark ? _darkCoralSoft : _coralSoft,
      onTertiaryContainer: dark ? _darkCoralDeep : _coralDeep,
      error: dark ? _darkCoral : _coral,
      onError: dark ? _darkCanvas : Colors.white,
      errorContainer: dark ? _darkCoralSoft : _coralSoft,
      onErrorContainer: dark ? _darkCoralDeep : _coralDeep,
      surface: dark ? _darkSurface : _surface,
      onSurface: dark ? _darkInk : _ink,
      onSurfaceVariant: dark ? _darkMuted : _muted,
      surfaceContainerLowest: dark ? _darkCanvas : _paper,
      surfaceContainerLow: dark ? _darkCanvas : _paper,
      surfaceContainer: dark ? _darkRaised : _raised,
      surfaceContainerHigh: dark ? _darkSurface : _surface,
      surfaceContainerHighest: dark ? _darkRaised : _raised,
      outline: dark ? _darkLineStrong : _lineStrong,
      outlineVariant: dark ? _darkLine : _line,
      shadow: _ink,
      scrim: _ink,
      inverseSurface: dark ? _darkInk : _ink,
      onInverseSurface: dark ? _darkCanvas : _paper,
      inversePrimary: dark ? _teal : _darkTeal,
      surfaceTint: Colors.transparent,
    );

    final theme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surfaceContainerLowest,
      canvasColor: scheme.surfaceContainerLowest,
      splashFactory: InkSparkle.splashFactory,
      visualDensity: VisualDensity.standard,
      extensions: <ThemeExtension<dynamic>>[
        dark ? MapColors.dark : MapColors.light,
      ],
    );

    return theme.copyWith(
      textTheme: _textTheme(theme.textTheme),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant,
        thickness: 1,
        space: 1,
      ),
      iconTheme: IconThemeData(color: scheme.onSurface, size: 22),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface,
        hintStyle: TextStyle(
          color: scheme.onSurfaceVariant,
          fontSize: 15,
          fontFamily: 'Atkinson',
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.control),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.control),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.control),
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: scheme.inverseSurface,
        contentTextStyle: TextStyle(
          color: scheme.onInverseSurface,
          fontFamily: 'Atkinson',
          fontWeight: FontWeight.w700,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: scheme.primary,
        selectionColor: scheme.primary.withValues(alpha: 0.2),
        selectionHandleColor: scheme.primary,
      ),
    );
  }

  static TextTheme _textTheme(TextTheme base) {
    const display = TextStyle(
      fontFamily: 'Fraunces',
      fontWeight: FontWeight.w600,
      color: null,
      fontVariations: [FontVariation('opsz', 47)],
    );
    final ui = base.bodyMedium?.copyWith(fontFamily: 'Atkinson');

    return base.copyWith(
      displayLarge: display.copyWith(
        fontSize: 47,
        height: 0.98,
        letterSpacing: -2.1,
      ),
      displayMedium: display.copyWith(
        fontSize: 43,
        height: 0.98,
        letterSpacing: -1.9,
      ),
      displaySmall: display.copyWith(
        fontSize: 34,
        height: 1.02,
        letterSpacing: -1.0,
      ),
      headlineLarge: display.copyWith(
        fontSize: 33,
        height: 1.05,
        letterSpacing: -1.1,
      ),
      headlineMedium: display.copyWith(
        fontSize: 31,
        height: 1.05,
        letterSpacing: -1.0,
      ),
      headlineSmall: display.copyWith(
        fontSize: 27,
        height: 1.02,
        letterSpacing: -0.8,
      ),
      titleLarge: ui?.copyWith(
        fontSize: 22,
        height: 1.2,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
      ),
      titleMedium: ui?.copyWith(
        fontSize: 18,
        height: 1.25,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
      ),
      titleSmall: ui?.copyWith(
        fontSize: 16,
        height: 1.25,
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: ui?.copyWith(fontSize: 15, height: 1.55),
      bodyMedium: ui?.copyWith(fontSize: 13, height: 1.5),
      bodySmall: ui?.copyWith(fontSize: 11.5, height: 1.45),
      labelLarge: ui?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
      ),
      labelMedium: ui?.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      labelSmall: const TextStyle(
        fontFamily: 'PlexMono',
        fontSize: 9.5,
        fontWeight: FontWeight.w500,
        letterSpacing: 1.0,
      ),
    );
  }
}

abstract final class AppText {
  static TextStyle mono(
    BuildContext context, {
    double size = 10,
    Color? color,
    FontWeight weight = FontWeight.w500,
    double letterSpacing = 1.0,
    double height = 1.35,
  }) {
    return TextStyle(
      fontFamily: 'PlexMono',
      fontSize: size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      height: height,
      color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
    );
  }

  static TextStyle ui(
    BuildContext context, {
    double size = 13,
    Color? color,
    FontWeight weight = FontWeight.w400,
    double height = 1.5,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: 'Atkinson',
      fontSize: size,
      fontWeight: weight,
      letterSpacing: letterSpacing,
      height: height,
      color: color ?? Theme.of(context).colorScheme.onSurface,
    );
  }

  static TextStyle display(
    BuildContext context, {
    double size = 34,
    Color? color,
    double height = 1.02,
    double letterSpacing = -1,
  }) {
    return TextStyle(
      fontFamily: 'Fraunces',
      fontWeight: FontWeight.w600,
      fontSize: size,
      height: height,
      letterSpacing: letterSpacing,
      fontVariations: [FontVariation('opsz', size.clamp(9, 144))],
      color: color ?? Theme.of(context).colorScheme.onSurface,
    );
  }
}
