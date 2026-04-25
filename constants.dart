import 'package:flutter/material.dart';

class AppColors {
  // Exact colors from the web app CSS
  static const Color primaryGreen = Color(0xFF0B3618);
  static const Color secondaryGreen = Color(0xFF1A5C2E);
  static const Color accentTeal = Color(0xFF00A896);
  static const Color backgroundDark1 = Color(0xFF1A1A2E);
  static const Color backgroundDark2 = Color(0xFF16213E);

  // Status colors
  static const Color successGreen = Color(0xFF2E7D32);
  static const Color successBg = Color(0xFFE8F5E9);
  static const Color errorRed = Color(0xFFD32F2F);
  static const Color errorBg = Color(0xFFFFE6E6);
  static const Color infoBlue = Color(0xFF1565C0);
  static const Color infoBg = Color(0xFFE3F2FD);

  // Occupancy colors
  static const Color occupancyLow = Color(0xFF4CAF50);
  static const Color occupancyMedium = Color(0xFFFF9800);
  static const Color occupancyHigh = Color(0xFFF44336);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGreen,
          primary: AppColors.primaryGreen,
          secondary: AppColors.accentTeal,
        ),
        fontFamily: 'Roboto',
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 2),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 2),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide:
                const BorderSide(color: AppColors.primaryGreen, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.errorRed, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 52),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            textStyle:
                const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      );
}
