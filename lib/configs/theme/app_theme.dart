import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';

/// ============================================================================
/// AppThemes — Konfigurasi ThemeData global aplikasi.
///
/// Saat ini hanya mendukung light mode. Untuk menambahkan dark mode,
/// buat method `dark()` dan tambahkan ke MaterialApp dengan themeMode.
///
/// TODO: Tambahkan dark mode jika dibutuhkan.
/// ============================================================================
class AppThemes {
  AppThemes._();

  /// Light theme — tema default aplikasi.
  static ThemeData light() => ThemeData(
    fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      surface: AppColors.background,
      error: AppColors.red,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.white,
      elevation: 0,
      centerTitle: true,
    ),
    useMaterial3: true,
  );

  // TODO: Uncomment dan sesuaikan jika butuh dark mode
  // static ThemeData dark() => ThemeData(
  //   fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
  //   colorScheme: const ColorScheme.dark(
  //     primary: AppColors.primary,
  //     secondary: AppColors.secondary,
  //   ),
  //   useMaterial3: true,
  // );
}
