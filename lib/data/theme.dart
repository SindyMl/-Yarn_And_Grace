import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class YarnGraceTheme {
  // Light Theme Colors
  static const Color lightPrimary = Color(0xFF6C2F00); // Saddle Brown
  static const Color lightOnPrimary = Colors.white;
  static const Color lightPrimaryContainer = Color(0xFF8B4513);
  static const Color lightOnPrimaryContainer = Color(0xFFFFC29F);

  static const Color lightSecondary = Color(0xFF7B535C); // Dusty Pink / Soft Rose
  static const Color lightOnSecondary = Colors.white;
  static const Color lightSecondaryContainer = Color(0xFFFECAD4);
  static const Color lightOnSecondaryContainer = Color(0xFF7A525B);

  static const Color lightBackground = Color(0xFFFBFBE2); // Cream / Warm White
  static const Color lightOnBackground = Color(0xFF1B1D0E);
  static const Color lightSurface = Color(0xFFFBFBE2);
  static const Color lightOnSurface = Color(0xFF1B1D0E);
  static const Color lightSurfaceVariant = Color(0xFFE4E4CC);
  static const Color lightOnSurfaceVariant = Color(0xFF54433A);
  static const Color lightOutline = Color(0xFF877369);

  // Dark Theme Colors
  static const Color darkPrimary = Color(0xFFFFB68C); // Warm Peach / Saddle Brown Dim
  static const Color darkOnPrimary = Color(0xFF321200);
  static const Color darkPrimaryContainer = Color(0xFF6C2F00);
  static const Color darkOnPrimaryContainer = Color(0xFFFFDBC9);

  static const Color darkSecondary = Color(0xFFECB9C4); // Dusty Pink Dim
  static const Color darkOnSecondary = Color(0xFF2F121A);
  static const Color darkSecondaryContainer = Color(0xFF613C45);
  static const Color darkOnSecondaryContainer = Color(0xFFFFD9E0);

  static const Color darkBackground = Color(0xFF1E100C); // Deep Mahogany
  static const Color darkOnBackground = Color(0xFFF2F2D9); // Beige / Tan
  static const Color darkSurface = Color(0xFF2B1B17); // Muted Umber
  static const Color darkOnSurface = Color(0xFFF2F2D9);
  static const Color darkSurfaceVariant = Color(0xFF3E2C27);
  static const Color darkOnSurfaceVariant = Color(0xFFDAC2B6);
  static const Color darkOutline = Color(0xFF877369);

  // Typography helpers
  static TextTheme _buildTextTheme(TextTheme base, Color textColor) {
    return base.copyWith(
      displayLarge: GoogleFonts.playfairDisplay(
        textStyle: base.displayLarge?.copyWith(
          fontSize: 42,
          fontWeight: FontWeight.bold,
          height: 1.23,
          letterSpacing: -0.01,
          color: textColor,
        ),
      ),
      headlineLarge: GoogleFonts.playfairDisplay(
        textStyle: base.headlineLarge?.copyWith(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          height: 1.25,
          color: textColor,
        ),
      ),
      headlineMedium: GoogleFonts.playfairDisplay(
        textStyle: base.headlineMedium?.copyWith(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          height: 1.33,
          color: textColor,
        ),
      ),
      bodyLarge: GoogleFonts.montserrat(
        textStyle: base.bodyLarge?.copyWith(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 1.55,
          color: textColor,
        ),
      ),
      bodyMedium: GoogleFonts.montserrat(
        textStyle: base.bodyMedium?.copyWith(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 1.5,
          color: textColor,
        ),
      ),
      labelLarge: GoogleFonts.montserrat(
        textStyle: base.labelLarge?.copyWith(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          height: 1.43,
          letterSpacing: 0.02,
          color: textColor,
        ),
      ),
      bodySmall: GoogleFonts.montserrat(
        textStyle: base.bodySmall?.copyWith(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          height: 1.33,
          color: textColor,
        ),
      ),
    );
  }

  // Light Theme Configuration
  static ThemeData get lightTheme {
    final baseTheme = ThemeData.light();
    return baseTheme.copyWith(
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: lightPrimary,
        onPrimary: lightOnPrimary,
        primaryContainer: lightPrimaryContainer,
        onPrimaryContainer: lightOnPrimaryContainer,
        secondary: lightSecondary,
        onSecondary: lightOnSecondary,
        secondaryContainer: lightSecondaryContainer,
        onSecondaryContainer: lightOnSecondaryContainer,
        error: Color(0xFFBA1A1A),
        onError: Colors.white,
        surface: lightSurface,
        onSurface: lightOnSurface,
        surfaceContainerHighest: lightSurfaceVariant,
        onSurfaceVariant: lightOnSurfaceVariant,
        outline: lightOutline,
      ),
      scaffoldBackgroundColor: lightBackground,
      textTheme: _buildTextTheme(baseTheme.textTheme, lightOnBackground),
      appBarTheme: const AppBarTheme(
        backgroundColor: lightBackground,
        foregroundColor: lightOnBackground,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: lightSurfaceVariant,
        selectedItemColor: lightPrimary,
        unselectedItemColor: lightOutline,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        type: BottomNavigationBarType.fixed,
      ),
      cardTheme: CardThemeData(
        color: lightSurface,
        elevation: 1,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: lightSurfaceVariant, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: lightPrimary,
          foregroundColor: lightOnPrimary,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: lightSecondary,
          side: const BorderSide(color: lightSecondary, width: 2),
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Dark Theme Configuration
  static ThemeData get darkTheme {
    final baseTheme = ThemeData.dark();
    return baseTheme.copyWith(
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: darkPrimary,
        onPrimary: darkOnPrimary,
        primaryContainer: darkPrimaryContainer,
        onPrimaryContainer: darkOnPrimaryContainer,
        secondary: darkSecondary,
        onSecondary: darkOnSecondary,
        secondaryContainer: darkSecondaryContainer,
        onSecondaryContainer: darkOnSecondaryContainer,
        error: Color(0xFFBA1A1A),
        onError: Colors.white,
        surface: darkSurface,
        onSurface: darkOnSurface,
        surfaceContainerHighest: darkSurfaceVariant,
        onSurfaceVariant: darkOnSurfaceVariant,
        outline: darkOutline,
      ),
      scaffoldBackgroundColor: darkBackground,
      textTheme: _buildTextTheme(baseTheme.textTheme, darkOnBackground),
      appBarTheme: const AppBarTheme(
        backgroundColor: darkBackground,
        foregroundColor: darkOnBackground,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: darkSurface,
        selectedItemColor: darkPrimary,
        unselectedItemColor: darkOutline,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500, fontSize: 12),
        type: BottomNavigationBarType.fixed,
      ),
      cardTheme: CardThemeData(
        color: darkSurface,
        elevation: 1,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: darkSurfaceVariant, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: darkPrimary,
          foregroundColor: darkOnPrimary,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: darkSecondary,
          side: const BorderSide(color: darkSecondary, width: 2),
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: GoogleFonts.montserrat(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
