import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';

/// ============================================================================
/// AppTextStyles — Koleksi gaya teks yang konsisten di seluruh aplikasi.
///
/// Menggunakan Google Fonts (PlusJakartaSans) sehingga tidak perlu bundling
/// file .ttf secara manual. Jika ingin menggunakan font lokal, ganti
/// GoogleFonts.plusJakartaSans(...) dengan TextStyle(fontFamily: 'PlusJakartaSans').
///
/// TODO: Sesuaikan font dan ukuran sesuai design system proyek Anda.
/// ============================================================================
class AppTextStyles {
  AppTextStyles._();

  // --- Heading ---
  static TextStyle heading1 = GoogleFonts.plusJakartaSans(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle heading2 = GoogleFonts.plusJakartaSans(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static TextStyle heading3 = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.black,
  );

  // --- Body ---
  static TextStyle bodyLarge = GoogleFonts.plusJakartaSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  static TextStyle bodyMedium = GoogleFonts.plusJakartaSans(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  static TextStyle bodySmall = GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.black,
  );

  // --- Label & Button ---
  static TextStyle labelMedium = GoogleFonts.plusJakartaSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );

  static TextStyle labelSmall = GoogleFonts.plusJakartaSans(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.black,
  );

  // --- Caption & Hint ---
  static TextStyle caption = GoogleFonts.plusJakartaSans(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    color: Color(0xFF666666),
  );
}
