import 'package:shared_preferences/shared_preferences.dart';

/// ============================================================================
/// SharedPrefService — Penyimpanan key-value lokal untuk data non-sensitif.
///
/// Digunakan untuk menyimpan preferensi user, cache UI state, dll.
/// Harus dipanggil SharedPrefService.init() sebelum digunakan (di main.dart).
/// ============================================================================
class SharedPrefService {
  SharedPrefService._();

  static late SharedPreferences _prefs;

  /// Inisialisasi SharedPreferences — panggil di main() sebelum runApp().
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // --- Contoh Penyimpanan ---

  /// Simpan bahasa/locale yang dipilih user.
  static Future<void> saveLanguage(String locale) async {
    await _prefs.setString('language', locale);
  }

  static String? getLanguage() => _prefs.getString('language');

  /// Simpan status onboarding.
  static Future<void> setOnboardingCompleted(bool value) async {
    await _prefs.setBool('onboarding_completed', value);
  }

  static bool isOnboardingCompleted() =>
      _prefs.getBool('onboarding_completed') ?? false;

  // --- Utilitas ---

  /// Hapus semua data SharedPreferences.
  static Future<void> clearAll() async {
    await _prefs.clear();
  }

  // TODO: Tambahkan method penyimpanan sesuai kebutuhan proyek.
}
