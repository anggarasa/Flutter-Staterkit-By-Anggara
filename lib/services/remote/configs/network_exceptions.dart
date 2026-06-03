import 'package:freezed_annotation/freezed_annotation.dart';

part 'network_exceptions.freezed.dart';

/// ============================================================================
/// NetworkExceptions — Union class untuk mengelompokkan tipe-tipe error jaringan.
///
/// Digunakan bersama ApiResponse.error() untuk menyampaikan error secara
/// type-safe tanpa melempar exception. Setiap varian menyediakan pesan
/// yang dapat ditampilkan langsung ke pengguna.
/// ============================================================================
@freezed
abstract class NetworkExceptions<T> with _$NetworkExceptions<T> {
  /// Timeout pada koneksi, pengiriman, atau penerimaan data.
  const factory NetworkExceptions.timeout({required String? message}) =
      Timeout<T>;

  /// Server memberikan response dengan status code error (4xx, 5xx).
  const factory NetworkExceptions.badResponse({
    required String? statusCode,
    required String? message,
    required T data,
  }) = BadResponse<T>;

  /// Request dibatalkan oleh pengguna atau sistem.
  const factory NetworkExceptions.cancel({required String? message}) =
      Cancel<T>;

  /// Tidak ada koneksi internet.
  const factory NetworkExceptions.connectionError({required String? message}) =
      ConnectionError<T>;

  /// Error yang tidak diketahui/tidak terduga.
  const factory NetworkExceptions.unknown({required String? message}) =
      Unknown<T>;

  /// Error default / fallback.
  const factory NetworkExceptions.defaultError({required String? message}) =
      DefaultError<T>;
}
