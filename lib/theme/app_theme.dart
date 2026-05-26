import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color surface = Color(0xFF131313);
  static const Color surfaceContainer = Color(0xFF201F1F);
  static const Color surfaceContainerLow = Color(0xFF1C1B1B);
  static const Color surfaceContainerHigh = Color(0xFF2A2A2A);
  static const Color surfaceContainerHighest = Color(0xFF353534);
  static const Color surfaceContainerLowest = surfaceContainerLow;
  static const Color surfaceBright = Color(0xFF3A3939);
  static const Color outline = Color(0xFF988CA0);
  static const Color outlineVariant = Color(0xFF4C4354);
  static const Color primary = Color(0xFFDCB8FF);
  static const Color primaryContainer = Color(0xFF8A2BE2);
  static const Color onSurface = Color(0xFFE5E2E1);
  static const Color onSurfaceVariant = Color(0xFFCFC2D7);
  static const Color onPrimaryContainer = Color(0xFFEED9FF);
  static const Color error = Color(0xFFFFB4AB);
  static const Color errorContainer = Color(0xFF93000A);

  static ThemeData dark() {
    final colorScheme = ColorScheme.dark(
      surface: surface,
      surfaceVariant: surfaceContainerHighest,
      primary: primary,
      secondary: primaryContainer,
      onPrimary: onSurface,
      onSecondary: onSurface,
      onSurface: onSurface,
      error: error,
      outline: outline,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surface,
      canvasColor: surface,
      colorScheme: colorScheme,
      primaryColor: primary,
      splashFactory: InkRipple.splashFactory,
      appBarTheme: AppBarTheme(
        backgroundColor: surfaceContainer.withOpacity(0.9),
        elevation: 0,
        iconTheme: const IconThemeData(color: onSurface),
        titleTextStyle: GoogleFonts.epilogue(
          color: onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
      ),
      iconTheme: const IconThemeData(color: onSurface),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.epilogue(
          color: onSurface,
          fontSize: 48,
          fontWeight: FontWeight.w900,
        ),
        displayMedium: GoogleFonts.epilogue(
          color: onSurface,
          fontSize: 36,
          fontWeight: FontWeight.w900,
        ),
        displaySmall: GoogleFonts.epilogue(
          color: onSurface,
          fontSize: 28,
          fontWeight: FontWeight.w800,
        ),
        headlineMedium: GoogleFonts.epilogue(
          color: onSurface,
          fontSize: 24,
          fontWeight: FontWeight.w800,
        ),
        headlineSmall: GoogleFonts.epilogue(
          color: onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w800,
        ),
        titleLarge: GoogleFonts.inter(
          color: onSurface,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        titleMedium: GoogleFonts.inter(
          color: onSurfaceVariant,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.inter(
          color: onSurface,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),
        bodyMedium: GoogleFonts.inter(
          color: onSurfaceVariant,
          fontSize: 14,
          fontWeight: FontWeight.w400,
        ),
        labelLarge: GoogleFonts.inter(
          color: primary,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerLow.withOpacity(0.8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: outlineVariant.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: outlineVariant.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: primary.withOpacity(0.65)),
        ),
        labelStyle: GoogleFonts.inter(
          color: onSurfaceVariant,
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
        hintStyle: GoogleFonts.inter(
          color: onSurfaceVariant.withOpacity(0.8),
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryContainer,
          foregroundColor: onPrimaryContainer,
          textStyle: GoogleFonts.epilogue(fontWeight: FontWeight.w800, fontSize: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        ),
      ),
    );
  }
}
