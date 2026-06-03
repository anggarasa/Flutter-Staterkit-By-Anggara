import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:app_starterkit/app.dart';
import 'package:app_starterkit/services/local/shared_preference/shared_preferences_service.dart';

/// ============================================================================
/// Main Entry Point — Titik masuk aplikasi.
///
/// Urutan inisialisasi:
/// 1. WidgetsFlutterBinding.ensureInitialized()
/// 2. EasyLocalization.ensureInitialized()
/// 3. Load .env file
/// 4. Init SharedPreferences
/// 5. runApp() dengan EasyLocalization wrapper
///
/// TODO: Tambahkan inisialisasi lain di sini jika perlu
/// (Firebase, Crashlytics, Deep Links, dll.)
/// ============================================================================
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await SharedPrefService.init();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('id')],
      path: 'assets/translations',
      fallbackLocale: const Locale('id'),
      saveLocale: true,
      child: const MyApp(),
    ),
  );
}
