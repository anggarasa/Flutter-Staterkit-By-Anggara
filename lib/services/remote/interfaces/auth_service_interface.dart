import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/model/auth/login/login_response_model.dart';
import 'package:app_starterkit/services/remote/model/common/base_response/base_response_model.dart';

/// ============================================================================
/// AuthServiceInterface — Kontrak abstrak untuk service autentikasi.
///
/// Mendefinisikan semua operasi auth yang harus diimplementasikan.
/// Digunakan agar BLoC/Cubit bergantung pada abstraksi, bukan implementasi.
///
/// CARA MEMBUAT SERVICE INTERFACE BARU:
/// 1. Buat file `<nama>_service_interface.dart` di interfaces/
/// 2. Definisikan semua method yang diperlukan dengan return type `ApiResponse<T>`
/// 3. Buat implementasi concrete di implementations/`<nama>_service.dart`
/// ============================================================================
abstract class AuthServiceInterface {
  Future<ApiResponse<LoginResponseModel>> login({
    required String userContact,
    required String password,
  });

  Future<ApiResponse<BaseResponseModel>> requestOtp({
    required String userContact,
  });

  // TODO: Tambahkan method auth lainnya
  // Future<ApiResponse<BaseResponseModel>> register({...});
  // Future<ApiResponse<RefreshTokenResponseModel>> refreshToken();
  // Future<ApiResponse<BaseResponseModel>> logout();
}
