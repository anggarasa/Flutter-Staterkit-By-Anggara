import 'package:flutter/material.dart';

/// ============================================================================
/// AppColors — Palet warna kustom aplikasi.
///
/// Semua warna didefinisikan sebagai static const untuk konsistensi di seluruh
/// aplikasi. Gunakan AppColors.primary, AppColors.secondary, dll.
///
/// TODO: Sesuaikan warna-warna ini dengan brand guideline proyek Anda.
/// ============================================================================
class AppColors {
  AppColors._(); // Mencegah instansiasi

  // --- Warna Utama (Brand Colors) ---
  /// Warna utama aplikasi — Forest Green Dark
  static const Color primary = Color(0xFF1B3C33);

  /// Warna sekunder — Forest Green Light
  static const Color secondary = Color(0xFF2B5F51);

  // --- Warna Latar & Kontainer ---
  /// Warna latar belakang halaman utama
  static const Color background = Color(0xFFF2FFFC);

  /// Warna kontainer/kartu
  static const Color container = Color(0xFFD9F6EF);

  // --- Warna Netral ---
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);

  // --- Warna Semantik (Status) ---
  /// Warna sukses / positif
  static const Color green = Color(0xFF34C759);

  /// Warna peringatan / warning
  static const Color yellow = Color(0xFFFFCC00);

  /// Warna error / destruktif
  static const Color red = Color(0xFFFF383C);

  /// Warna informasi / link
  static const Color blue = Color(0xFF0088FF);

  /// Warna aksen ungu
  static const Color purple = Color(0xFF6155F5);

  // --- Warna Teks Kustom ---
  /// Warna teks hijau teal
  static const Color greenText = Color(0xFF03898B);

  // --- Warna Komponen Spesifik ---
  /// TODO: Tambahkan warna spesifik proyek di bawah ini
  static const Color greenButton = Color(0xFF2B5F51);
  static const Color redBg = Color(0xFFFFE3E6);
  static const Color containerRed = Color(0xFFFFEEF0);
  static const Color yellowWhite = Color(0xFFFFEFD0);

  // --- Gradien ---
  static const Color gradientPrimary = Color(0xFF134E5E);
  static const Color gradientSecondary = Color(0xFF71B280);
}
