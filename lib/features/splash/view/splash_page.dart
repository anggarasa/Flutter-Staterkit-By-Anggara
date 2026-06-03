import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:app_starterkit/configs/route/route_name.dart';
import 'package:app_starterkit/configs/theme/app_colors.dart';
import 'package:app_starterkit/configs/theme/app_text_styles.dart';

/// ============================================================================
/// SplashPage — Halaman splash screen awal.
///
/// Menampilkan logo/brand dan otomatis navigasi ke halaman utama
/// setelah delay. Bisa ditambahkan pengecekan token untuk auto-login.
/// ============================================================================
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // TODO: Tambahkan pengecekan token untuk auto-login di sini
    // final token = await SecureStorageService().readAccessToken();
    // if (token != null) { navigate to home } else { navigate to login }

    await Future.delayed(const Duration(seconds: 2));
    if (mounted) {
      context.goNamed(RouteName.navigation);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // TODO: Ganti dengan logo aplikasi Anda
            Icon(
              Icons.rocket_launch_rounded,
              size: 80,
              color: AppColors.primary,
            ),
            const SizedBox(height: 24),
            Text(
              "App Starterkit",
              style: AppTextStyles.heading1,
            ),
            const SizedBox(height: 8),
            Text(
              "Flutter Architecture Blueprint",
              style: AppTextStyles.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
