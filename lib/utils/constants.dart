/// ============================================================================
/// EnvConst — Konstanta key untuk environment variables (.env file).
///
/// Digunakan dengan flutter_dotenv: dotenv.env[EnvConst.baseUrl]
/// ============================================================================
class EnvConst {
  EnvConst._();

  static const String baseUrl = "BASE_URL";
  static const String googleMapApiKeys = "GOOGLE_MAPS_API_KEY";

  // TODO: Tambahkan key environment variable lainnya
}

/// ============================================================================
/// OptionConst — Konstanta untuk Dio options extra.
///
/// Digunakan untuk mengontrol perilaku interceptor pada Dio.
/// ============================================================================
class OptionConst {
  OptionConst._();

  /// Key untuk menentukan apakah request membutuhkan token Authorization.
  /// Set ke false di endpoint yang tidak memerlukan autentikasi (login, register).
  static const String requireAuth = "require_auth";
}
