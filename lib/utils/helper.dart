import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:app_starterkit/configs/route/route_name.dart';
import 'package:app_starterkit/configs/route/routes.dart';
import 'package:app_starterkit/services/local/secure_storage/secure_storage_service.dart';

/// ============================================================================
/// Helper Functions — Fungsi utilitas global.
///
/// Berisi fungsi-fungsi yang sering digunakan di seluruh aplikasi.
/// ============================================================================

/// Konversi CSS degree ke gradient radians.
double cssDegToGradientRads(double cssDegree) {
  return (cssDegree - 90) * pi / 180;
}

/// Format angka ke format mata uang Indonesia (Rp).
String convertToCurrency(
  num number, {
  int decimalDigit = 0,
  String symbol = "Rp ",
  String locale = "id",
}) {
  NumberFormat currencyFormatter = NumberFormat.currency(
    locale: locale,
    symbol: symbol,
    decimalDigits: decimalDigit,
  );
  return currencyFormatter.format(number);
}

/// Konversi file gambar ke base64 string.
String convertImageFileToBase64(
  File image, {
  String type = "jpeg",
  bool withMime = false,
}) {
  final bytes = image.readAsBytesSync();
  final encodedBytes = base64Encode(bytes);
  String base64Image = "data:image/$type;base64,$encodedBytes";
  return withMime ? base64Image : encodedBytes;
}

/// Periksa apakah user sudah login, jika belum redirect ke halaman login.
void checkLogin(void Function() onLoggedIn, {void Function()? action}) async {
  final accessToken = await SecureStorageService().readAccessToken();
  if (accessToken == null || accessToken.isEmpty) {
    final result = await Routes.router.pushNamed(RouteName.login);
    if (result == true && action != null) action();
    return;
  }
  onLoggedIn();
}

/// Buka URL di browser eksternal.
Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Validasi apakah string adalah format email.
bool checkIsEmail(String value) {
  final emailRegex = RegExp(
    r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
    caseSensitive: false,
  );
  return emailRegex.hasMatch(value);
}

/// Ubah nomor telepon yang diawali 0 menjadi kode negara 62 (Indonesia).
String handlePhoneCountryCode(String phoneNumber) {
  if (phoneNumber.isEmpty) return "";
  if (phoneNumber.startsWith("0")) {
    return "62${phoneNumber.substring(1)}";
  }
  return phoneNumber;
}

/// Handle kontak user — jika email, kembalikan apa adanya; jika nomor telepon, tambahkan kode negara.
String handleUserContact(String userContact) {
  if (checkIsEmail(userContact)) return userContact;
  return handlePhoneCountryCode(userContact);
}
