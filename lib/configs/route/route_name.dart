/// ============================================================================
/// RouteName — Konstanta nama route terpusat.
///
/// Semua nama route didefinisikan di sini sebagai single source of truth.
/// Gunakan RouteName.xxx saat memanggil context.goNamed() atau pushNamed().
///
/// CARA MENAMBAH ROUTE BARU:
/// 1. Tambahkan konstanta baru di class ini (e.g. static const myPage = "my_page")
/// 2. Tambahkan GoRoute di routes.dart
/// 3. Buat halaman di folder `features/<feature_name>/view/`
/// ============================================================================
class RouteName {
  RouteName._();

  // --- Navigasi Utama ---
  static const splash = "splash";
  static const navigation = "navigation";

  // --- Auth ---
  static const login = "login";

  // --- Fitur Contoh: Home ---
  static const home = "home";

  // TODO: Tambahkan route baru di sini
  // static const register = "register";
  // static const profile = "profile";
  // static const settings = "settings";
}
