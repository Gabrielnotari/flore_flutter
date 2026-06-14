// lib/core/theme/app_theme.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Paleta principal — extraída das telas Kotlin
  static const primary      = Color(0xFFE8889A);  // rosa Florê
  static const primaryLight = Color(0xFFF5C6CF);
  static const primaryDark  = Color(0xFFC4607A);
  static const accent       = Color(0xFFF5A623);  // dourado/amarelo (botão Registrar)
  static const background   = Color(0xFFFFF8F8);  // fundo levemente rosado
  static const surface      = Color(0xFFFFFFFF);
  static const textPrimary  = Color(0xFF2D2D2D);
  static const textSecondary= Color(0xFF8A8A8A);
  static const textHint     = Color(0xFFB0B0B0);
  static const border       = Color(0xFFEEE0E3);
  static const categoryBg   = Color(0xFFFCEEF1);
  static const green        = Color(0xFF4CAF50);  // badge moda circular
  static const cardBg       = Color(0xFFFFF0F2);
  static const error        = Color(0xFFE53935);
}

class AppTheme {
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary:   AppColors.primary,
      secondary: AppColors.accent,
      background:AppColors.background,
      surface:   AppColors.surface,
      error:     AppColors.error,
    ),
    scaffoldBackgroundColor: AppColors.background,
    textTheme: GoogleFonts.poppinsTextTheme().copyWith(
      displayLarge: GoogleFonts.poppins(
          fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primary),
      headlineMedium: GoogleFonts.poppins(
          fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
      titleLarge: GoogleFonts.poppins(
          fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
      titleMedium: GoogleFonts.poppins(
          fontSize: 15, fontWeight: FontWeight.w500, color: AppColors.textPrimary),
      bodyMedium: GoogleFonts.poppins(
          fontSize: 14, color: AppColors.textPrimary),
      bodySmall: GoogleFonts.poppins(
          fontSize: 12, color: AppColors.textSecondary),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: AppColors.border, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      hintStyle: GoogleFonts.poppins(color: AppColors.textHint, fontSize: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        textStyle: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),
        elevation: 0,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      titleTextStyle: GoogleFonts.poppins(
          fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    ),
  );
}