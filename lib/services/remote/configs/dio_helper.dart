import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import 'package:app_starterkit/configs/route/route_name.dart';
import 'package:app_starterkit/configs/route/routes.dart';
import 'package:app_starterkit/services/local/secure_storage/secure_storage_service.dart';
import 'package:app_starterkit/utils/constants.dart';

/// ============================================================================
/// DioHelper — Factory untuk membuat instance Dio yang sudah dikonfigurasi.
///
/// Fitur bawaan:
/// 1. Auto-inject Authorization header dari Secure Storage
/// 2. Silent refresh token saat menerima 401 Unauthorized
/// 3. Auto-redirect ke login jika refresh token juga gagal
/// 4. PrettyDioLogger & Chucker inspector di mode debug
///
/// PENGGUNAAN DI SERVICE:
/// ```dart
/// class MyService {
///   final Dio dio;
///   MyService() : dio = DioHelper.createDio("${dotenv.env[EnvConst.baseUrl]}");
/// }
/// ```
/// ============================================================================
class DioHelper {
  DioHelper._();

  static Dio createDio(String baseUrl) {
    final Dio dio = Dio(BaseOptions(baseUrl: baseUrl));

    // --- Interceptor: Auth & Refresh Token ---
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final requireAuth = options.extra[OptionConst.requireAuth] ?? true;
          if (requireAuth) {
            final accessToken = await SecureStorageService().readAccessToken();
            if (accessToken != null) {
              options.headers["Authorization"] = "Bearer $accessToken";
            }
          }
          return handler.next(options);
        },
        onResponse: (response, handler) => handler.next(response),
        onError: (DioException error, handler) async {
          final requireAuth =
              error.requestOptions.extra[OptionConst.requireAuth] ?? true;

          if (error.response?.statusCode == 401 && requireAuth == true) {
            // TODO: Implementasi refresh token di service Anda.
            // Contoh pola dari proyek lama:
            //
            // final refreshTokenResponse = await AuthService().refreshToken();
            // if (refreshTokenResponse is Success) {
            //   final accessToken = await SecureStorageService().readAccessToken();
            //   error.requestOptions.headers["Authorization"] = "Bearer $accessToken";
            //   final newResponse = await dio.request(
            //     error.requestOptions.path,
            //     queryParameters: error.requestOptions.queryParameters,
            //     data: error.requestOptions.data,
            //     options: Options(
            //       method: error.requestOptions.method,
            //       headers: error.requestOptions.headers,
            //     ),
            //   );
            //   return handler.resolve(newResponse);
            // } else {
            //   // Refresh gagal — logout dan redirect ke login
            //   await SecureStorageService().deleteAll();
            //   SharedPrefService.clearAll();
            //   Routes.router.goNamed(RouteName.login);
            // }

            // Fallback: langsung logout
            await SecureStorageService().deleteAll();
            Routes.router.goNamed(RouteName.login);
          }
          return handler.next(error);
        },
      ),
    );

    // --- Debug-only interceptors ---
    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          request: true,
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          error: true,
        ),
      );
      dio.interceptors.add(ChuckerDioInterceptor());
    }

    return dio;
  }
}
