import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';

part 'api_response.freezed.dart';

/// ============================================================================
/// `ApiResponse<T>` — Wrapper fungsional untuk hasil API call.
///
/// Menggunakan Freezed union class untuk memastikan setiap response
/// selalu di-handle sebagai Success atau Error (Result pattern).
///
/// PENGGUNAAN:
/// ```dart
/// final response = await myService.fetchData();
/// response.when(
///   success: (data) => /* handle data */,
///   error: (error) => /* handle error */,
/// );
/// ```
/// ============================================================================
@freezed
class ApiResponse<T> with _$ApiResponse<T> {
  const factory ApiResponse.success(T data) = Success<T>;
  const factory ApiResponse.error(NetworkExceptions error) = ApiError<T>;
}
