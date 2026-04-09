import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Brand Colors
  static const Color primary = Color(0xFF031636);
  static const Color secondary = Color(0xFF006C49);
  
  // Kinetic Accents
  static const Color secondaryContainer = Color(0xFF6BF8BB);
  static const Color onSecondaryContainer = Color(0xFF00714D);
  static const Color primaryContainer = Color(0xFF1A2B4C);
  
  // Neutrals / Surfaces
  static const Color surface = Color(0xFFFBF8FC);
  static const Color background = Color(0xFFFBF8FC);
  static const Color onSurface = Color(0xFF1B1B1E);
  static const Color onSurfaceVariant = Color(0xFF44474E);
  static const Color surfaceContainerHigh = Color(0xFFE9E7EB);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color outlineVariant = Color(0xFFC5C6CF);
  
  // Gradients
  static const LinearGradient kineticGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF031636),
      Color(0xFF1A2B4C),
    ],
  );
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: AppColors.primary,
        height: 1.1,
      ),
      headlineMedium: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        height: 1.2,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurface,
      ),
    ),
  );
}
