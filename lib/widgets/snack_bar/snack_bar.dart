import 'package:flutter/material.dart';

import 'package:app_starterkit/configs/navigator_keys.dart';
import 'package:app_starterkit/configs/theme/app_colors.dart';

/// ============================================================================
/// SnackBar — Fungsi helper untuk menampilkan notifikasi di bagian bawah layar.
///
/// Bisa dipanggil dengan atau tanpa BuildContext:
/// - showSnackBar(context, "Pesan") → menggunakan ScaffoldMessenger dari context
/// - showGlobalSnackBar("Pesan") → menggunakan global scaffoldMessengerKey
/// ============================================================================
void showSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: const TextStyle(fontSize: 12, color: AppColors.white),
      ),
      backgroundColor: AppColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    ),
  );
}

/// Tampilkan snackbar menggunakan global key (tanpa BuildContext).
void showGlobalSnackBar(String message) {
  scaffoldMessengerKey.currentState?.showSnackBar(
    SnackBar(
      content: Text(
        message,
        style: const TextStyle(fontSize: 12, color: AppColors.white),
      ),
      backgroundColor: AppColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    ),
  );
}
