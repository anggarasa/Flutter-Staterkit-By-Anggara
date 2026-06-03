import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// ============================================================================
/// SecureStorageService — Enkripsi penyimpanan data sensitif.
///
/// Menggunakan flutter_secure_storage untuk menyimpan access token,
/// refresh token, dan data kredensial lainnya secara aman.
/// ============================================================================
class SecureStorageService {
  static const _accessTokenKey = "access_token";
  static const _refreshTokenKey = "refresh_token";

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // --- Access Token ---
  Future<void> saveAccessToken(String token) async {
    await _storage.write(key: _accessTokenKey, value: token);
  }

  Future<String?> readAccessToken() async {
    return await _storage.read(key: _accessTokenKey);
  }

  Future<void> deleteAccessToken() async {
    await _storage.delete(key: _accessTokenKey);
  }

  // --- Refresh Token ---
  Future<void> saveRefreshToken(String token) async {
    await _storage.write(key: _refreshTokenKey, value: token);
  }

  Future<String?> readRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }

  Future<void> deleteRefreshToken() async {
    await _storage.delete(key: _refreshTokenKey);
  }

  // --- Utilitas ---
  /// Hapus semua data sensitif (digunakan saat logout).
  Future<void> deleteAll() async {
    await _storage.deleteAll();
  }

  /// Simpan data kustom dengan key tertentu.
  Future<void> write({required String key, required String value}) async {
    await _storage.write(key: key, value: value);
  }

  /// Baca data kustom berdasarkan key.
  Future<String?> read({required String key}) async {
    return await _storage.read(key: key);
  }
}
