import 'package:flutter/material.dart';

/// Gym palette: black base, neon green for work, red for rest, yellow for
/// prepare. Phase colors are stored as ARGB ints in routines.
abstract final class AppColors {
  static const black = Color(0xFF050505);
  static const surface = Color(0xFF121212);
  static const surfaceHigh = Color(0xFF1C1C1C);
  static const outline = Color(0xFF2E2E2E);

  static const work = Color(0xFF00E676);
  static const rest = Color(0xFFFF1744);
  static const prepare = Color(0xFFFFD600);
  static const cooldown = Color(0xFF00B0FF);

  /// Darker variants that keep contrast on a white background.
  static const workOnLight = Color(0xFF00A152);
  static const restOnLight = Color(0xFFD50000);
}

ThemeData buildTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final green = dark ? AppColors.work : AppColors.workOnLight;
  final red = dark ? AppColors.rest : AppColors.restOnLight;
  final scheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.work,
        brightness: brightness,
      ).copyWith(
        primary: green,
        onPrimary: Colors.black,
        primaryContainer: dark
            ? const Color(0xFF003D1F)
            : const Color(0xFFC8F7DC),
        onPrimaryContainer: dark ? AppColors.work : const Color(0xFF00391C),
        secondary: red,
        onSecondary: Colors.white,
        tertiary: AppColors.prepare,
        error: red,
        surface: dark ? AppColors.surface : const Color(0xFFF5F5F5),
        surfaceContainerLowest: dark ? AppColors.black : Colors.white,
        surfaceContainerLow: dark ? AppColors.surface : Colors.white,
        surfaceContainer: dark ? AppColors.surface : const Color(0xFFEFEFEF),
        surfaceContainerHigh: dark
            ? AppColors.surfaceHigh
            : const Color(0xFFE8E8E8),
        surfaceContainerHighest: dark
            ? const Color(0xFF262626)
            : const Color(0xFFE0E0E0),
        outline: dark ? const Color(0xFF555555) : const Color(0xFF9E9E9E),
        outlineVariant: dark ? AppColors.outline : const Color(0xFFD6D6D6),
      );

  final base = ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    brightness: brightness,
  );
  final text = base.textTheme.apply(
    bodyColor: scheme.onSurface,
    displayColor: scheme.onSurface,
  );

  return base.copyWith(
    scaffoldBackgroundColor: dark ? AppColors.black : const Color(0xFFF5F5F5),
    // Generous touch targets for one-handed use with sweaty hands.
    materialTapTargetSize: MaterialTapTargetSize.padded,
    textTheme: text.copyWith(
      headlineSmall: text.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
      titleLarge: text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
      titleMedium: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      labelLarge: text.labelLarge?.copyWith(fontWeight: FontWeight.w800),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: dark ? AppColors.black : const Color(0xFFF5F5F5),
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      titleTextStyle: text.titleLarge?.copyWith(
        fontWeight: FontWeight.w900,
        letterSpacing: 0.5,
      ),
    ),
    cardTheme: CardThemeData(
      clipBehavior: Clip.antiAlias,
      color: dark ? AppColors.surface : Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: scheme.outlineVariant),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 56),
        textStyle: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 56),
        textStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
        side: BorderSide(color: green, width: 2),
        foregroundColor: green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: green,
      foregroundColor: Colors.black,
      extendedTextStyle: const TextStyle(
        fontWeight: FontWeight.w900,
        fontSize: 16,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? Colors.black : null,
      ),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected) ? green : null,
      ),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? green : null,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? Colors.black : null,
        ),
        textStyle: const WidgetStatePropertyAll(
          TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: green, width: 2),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
    dividerTheme: DividerThemeData(color: scheme.outlineVariant),
    listTileTheme: const ListTileThemeData(minVerticalPadding: 12),
  );
}

/// White or black, whichever reads better on [background].
Color onColor(Color background) =>
    ThemeData.estimateBrightnessForColor(background) == Brightness.dark
    ? Colors.white
    : Colors.black;
