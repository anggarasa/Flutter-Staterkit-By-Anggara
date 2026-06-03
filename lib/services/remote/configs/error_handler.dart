import 'package:dio/dio.dart';

import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';

/// ============================================================================
/// ErrorHandler — Pemetaan DioException ke NetworkExceptions.
///
/// Class ini bertanggung jawab mengonversi exception dari Dio menjadi
/// tipe ApiResponse.error() yang konsisten. Digunakan di setiap service
/// implementation di blok catch.
///
/// PENGGUNAAN DI SERVICE:
/// ```dart
/// } catch (e) {
///   if (e is DioException) {
///     return ErrorHandler.handleException(e);
///   }
///   return ApiResponse.error(
///     NetworkExceptions.defaultError(message: e.toString()),
///   );
/// }
/// ```
/// ============================================================================
class ErrorHandler {
  ErrorHandler._();

  static ApiResponse<T> handleException<T>(
    DioException error, {
    String? message,
  }) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiResponse.error(
          NetworkExceptions.timeout(
            message: message ?? "Connection Timeout",
          ),
        );

      case DioExceptionType.badResponse:
        if (error.response != null && error.response?.data != null) {
          try {
            final Object? errorData = error.response?.data;
            final statusCode = error.response?.statusCode;

            if (errorData is Map) {
              final messageVal = errorData["message"];
              return ApiResponse.error(
                NetworkExceptions.badResponse(
                  statusCode: statusCode?.toString(),
                  message: message ?? (messageVal is String ? messageVal : "Bad Response"),
                  data: errorData,
                ),
              );
            } else if (errorData is String) {
              // HTML response dari server (error page)
              if (errorData.contains("<")) {
                return ApiResponse.error(
                  NetworkExceptions.defaultError(
                    message: message ?? "Unexpected error occurred",
                  ),
                );
              }
              return ApiResponse.error(
                NetworkExceptions.badResponse(
                  statusCode: statusCode?.toString(),
                  message: message ?? "Bad Response",
                  data: errorData,
                ),
              );
            }
          } catch (e) {
            return const ApiResponse.error(
              NetworkExceptions.unknown(
                message: "An unknown error occurred.",
              ),
            );
          }
        }
        return ApiResponse.error(
          NetworkExceptions.badResponse(
            statusCode: error.response?.statusCode.toString(),
            message: message ??
                "Received invalid status code: ${error.response?.statusCode}",
            data: null,
          ),
        );

      case DioExceptionType.cancel:
        return ApiResponse.error(
          NetworkExceptions.cancel(
            message: message ?? "Request to API server was cancelled",
          ),
        );

      case DioExceptionType.connectionError:
        return ApiResponse.error(
          NetworkExceptions.connectionError(
            message: message ??
                "Connection to API server failed due to internet connection",
          ),
        );

      case DioExceptionType.unknown:
        return ApiResponse.error(
          NetworkExceptions.unknown(
            message: message ?? "An unknown error occurred.",
          ),
        );

      default:
        return ApiResponse.error(
          NetworkExceptions.defaultError(
            message: message ?? "Unexpected error occurred",
          ),
        );
    }
  }
}
