import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Custom brand colors
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF121212);
  static const Color surfaceContainer = Color(0xFF1E1E1E);
  static const Color surfaceContainerHigh = Color(0xFF282A2B);
  static const Color surfaceContainerHighest = Color(0xFF333535);
  
  static const Color primary = Color(0xFFFFB4AC); // Tinted Red
  static const Color primaryContainer = Color(0xFFE31B23); // Velocity Red (Main Action Accent)
  static const Color onPrimary = Color(0xFF690006);
  static const Color onPrimaryContainer = Color(0xFFFFF9F8);
  
  static const Color secondary = Color(0xFFC8C6C5);
  static const Color onSecondary = Color(0xFF303030);
  static const Color secondaryContainer = Color(0xFF474746);
  static const Color onSecondaryContainer = Color(0xFFB7B5B4);
  
  static const Color outline = Color(0xFF5D3F3C);
  static const Color error = Color(0xFFFFB4AB);
  static const Color onError = Color(0xFF690005);
  
  // Custom spacing
  static const double baseSpacing = 8.0;
  static const double containerPadding = 20.0;
  static const double gutter = 16.0;

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: primaryContainer, // Velocity Red as main brand primary
        onPrimary: Colors.white,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        background: background,
        onBackground: Colors.white,
        surface: surface,
        onSurface: Colors.white,
        surfaceVariant: surfaceContainer,
        onSurfaceVariant: onSecondaryContainer,
        outline: outline,
        error: error,
        onError: onError,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.montserrat(
          fontSize: 40.0,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.8,
          height: 1.2,
          color: Colors.white,
        ),
        headlineLarge: GoogleFonts.montserrat(
          fontSize: 32.0,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.32,
          height: 1.25,
          color: Colors.white,
        ),
        headlineMedium: GoogleFonts.montserrat(
          fontSize: 24.0,
          fontWeight: FontWeight.bold,
          height: 1.33,
          color: Colors.white,
        ),
        bodyLarge: GoogleFonts.inter(
          fontSize: 18.0,
          fontWeight: FontWeight.normal,
          height: 1.55,
          color: Colors.white,
        ),
        bodyMedium: GoogleFonts.inter(
          fontSize: 16.0,
          fontWeight: FontWeight.normal,
          height: 1.5,
          color: Colors.white,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14.0,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.7,
          height: 1.4,
          color: Colors.white,
        ),
        labelSmall: GoogleFonts.inter(
          fontSize: 12.0,
          fontWeight: FontWeight.w500,
          height: 1.33,
          color: onSecondaryContainer,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
          side: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1.0,
          ),
        ),
        margin: EdgeInsets.zero,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerHigh,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.05)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: primaryContainer, width: 1.5),
        ),
        labelStyle: GoogleFonts.inter(color: onSecondaryContainer),
        hintStyle: GoogleFonts.inter(color: onSecondaryContainer.withOpacity(0.6)),
      ),
    );
  }
}
