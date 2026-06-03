import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/configs/dio_helper.dart';
import 'package:app_starterkit/services/remote/configs/error_handler.dart';
import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';
import 'package:app_starterkit/services/remote/interfaces/auth_service_interface.dart';
import 'package:app_starterkit/services/remote/model/auth/login/login_response_model.dart';
import 'package:app_starterkit/services/remote/model/common/base_response/base_response_model.dart';
import 'package:app_starterkit/utils/constants.dart';

/// ============================================================================
/// AuthService — Implementasi concrete dari AuthServiceInterface.
///
/// Melakukan HTTP call ke API server menggunakan Dio.
/// Setiap method mengikuti pola try-catch yang konsisten:
///   1. Buat body/params
///   2. Panggil dio.post/get/put/delete
///   3. Parse response ke model
///   4. Return ApiResponse.success(data)
///   5. Catch DioException → ErrorHandler.handleException()
///   6. Catch lainnya → ApiResponse.error(defaultError)
///
/// CARA MEMBUAT SERVICE BARU:
/// 1. Buat interface di interfaces/`<nama>_service_interface.dart`
/// 2. Buat implementasi di implementations/`<nama>_service.dart`
/// 3. Ikuti pola try-catch yang sama
/// ============================================================================
class AuthService implements AuthServiceInterface {
  final Dio dio;

  AuthService()
      : dio = DioHelper.createDio("${dotenv.env[EnvConst.baseUrl]}");

  @override
  Future<ApiResponse<LoginResponseModel>> login({
    required String userContact,
    required String password,
  }) async {
    try {
      final Map<String, dynamic> body = {
        "user_contact": userContact,
        "password": password,
      };
      Response response = await dio.post(
        "/v1/api/auth/signin",
        data: body,
        options: Options(extra: {OptionConst.requireAuth: false}),
      );
      final data = LoginResponseModel.fromJson(response.data);
      return ApiResponse.success(data);
    } catch (e) {
      if (e is DioException) {
        return ErrorHandler.handleException(e);
      }
      return ApiResponse.error(
        NetworkExceptions.defaultError(message: e.toString()),
      );
    }
  }

  @override
  Future<ApiResponse<BaseResponseModel>> requestOtp({
    required String userContact,
  }) async {
    try {
      final Map<String, dynamic> body = {"user_contact": userContact};
      Response response = await dio.post(
        "/v1/api/auth/request-otp",
        data: body,
        options: Options(extra: {OptionConst.requireAuth: false}),
      );
      final data = BaseResponseModel.fromJson(response.data);
      return ApiResponse.success(data);
    } catch (e) {
      if (e is DioException) {
        return ErrorHandler.handleException(e);
      }
      return ApiResponse.error(
        NetworkExceptions.defaultError(message: e.toString()),
      );
    }
  }
}
