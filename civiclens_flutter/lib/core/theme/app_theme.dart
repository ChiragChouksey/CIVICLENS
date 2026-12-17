import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// CivicLens design tokens — shared by the public website and the app.
abstract final class CivicColors {
  // Light theme
  static const lightBackground = Color(0xFFF7F8FA);
  static const lightSurface = Color(0xFFFFFFFF);
  static const lightText = Color(0xFF17191D);
  static const lightSecondary = Color(0xFF747A84);
  static const lightSilver = Color(0xFFC7CBD2);
  static const lightMetallic = Color(0xFFAEB5C0);
  static const lightBorder = Color(0xFFE6E9EE);

  // Dark theme
  static const darkBackground = Color(0xFF101216);
  static const darkSurface = Color(0xFF171A20);
  static const darkCard = Color(0xFF1D2129);
  static const darkText = Color(0xFFF4F5F7);
  static const darkSecondary = Color(0xFFA3A9B4);
  static const darkSilver = Color(0xFFAEB5C0);
  static const darkBorder = Color(0xFF303641);

  // Product accents
  static const primary = Color(0xFF3E5C76); // deep campus slate blue
  static const primaryLight = Color(0xFF7C96AC);
  static const campusGreen = Color(0xFF4E7A5B); // muted campus green
  static const campusGreenLight = Color(0xFF9DBFA9);

  // Report status colors (always paired with icons/labels, never color alone)
  static const statusOpen = Color(0xFFD9932C); // amber
  static const statusInProgress = Color(0xFF3E6FB0); // blue
  static const statusResolved = Color(0xFF3E8E5A); // green
}

abstract final class CivicTheme {
  static ThemeData light() => _build(
    brightness: Brightness.light,
    background: CivicColors.lightBackground,
    surface: CivicColors.lightSurface,
    card: CivicColors.lightSurface,
    text: CivicColors.lightText,
    secondary: CivicColors.lightSecondary,
    border: CivicColors.lightBorder,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    background: CivicColors.darkBackground,
    surface: CivicColors.darkSurface,
    card: CivicColors.darkCard,
    text: CivicColors.darkText,
    secondary: CivicColors.darkSecondary,
    border: CivicColors.darkBorder,
  );

  static ThemeData _build({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color card,
    required Color text,
    required Color secondary,
    required Color border,
  }) {
    final isDark = brightness == Brightness.dark;
    final scheme = ColorScheme(
      brightness: brightness,
      primary: CivicColors.primary,
      onPrimary: Colors.white,
      secondary: CivicColors.campusGreen,
      onSecondary: Colors.white,
      error: const Color(0xFFB4433C),
      onError: Colors.white,
      surface: surface,
      onSurface: text,
      surfaceContainerHighest: card,
      onSurfaceVariant: secondary,
      outline: border,
      outlineVariant: border,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      canvasColor: background,
      dividerColor: border,
    );

    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: text,
        displayColor: text,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.sora(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: text,
        ),
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: border),
        ),
        margin: EdgeInsets.zero,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: isDark ? const Color(0xFF14171D) : const Color(0xFFFDFDFE),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: CivicColors.primary, width: 1.6),
        ),
        hintStyle: TextStyle(color: secondary),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: CivicColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.sora(fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: text,
          minimumSize: const Size(0, 52),
          side: BorderSide(color: border),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: GoogleFonts.sora(fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: ZoomPageTransitionsBuilder(),
          TargetPlatform.iOS: ZoomPageTransitionsBuilder(),
          TargetPlatform.macOS: ZoomPageTransitionsBuilder(),
          TargetPlatform.windows: ZoomPageTransitionsBuilder(),
          TargetPlatform.linux: ZoomPageTransitionsBuilder(),
        },
      ),
    );
  }
}
