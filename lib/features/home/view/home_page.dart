import 'package:flutter/material.dart';

import 'package:app_starterkit/configs/theme/app_colors.dart';
import 'package:app_starterkit/configs/theme/app_text_styles.dart';

/// ============================================================================
/// HomePage — Halaman utama aplikasi (placeholder).
///
/// Ganti konten ini dengan implementasi fitur utama Anda.
/// ============================================================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text("Home"),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.primary, AppColors.secondary],
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                size: 64,
                color: AppColors.green,
              ),
              const SizedBox(height: 24),
              Text(
                "Starterkit Siap Digunakan! 🚀",
                style: AppTextStyles.heading2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                "Ganti halaman ini dengan fitur utama aplikasi Anda.",
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
