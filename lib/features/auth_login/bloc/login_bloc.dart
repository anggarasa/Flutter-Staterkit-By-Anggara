import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:app_starterkit/services/local/secure_storage/secure_storage_service.dart';
import 'package:app_starterkit/services/remote/configs/api_response.dart';
import 'package:app_starterkit/services/remote/configs/network_exceptions.dart';
import 'package:app_starterkit/services/remote/implementations/auth_service.dart';
import 'package:app_starterkit/services/remote/model/auth/login/login_response_model.dart';
import 'package:app_starterkit/services/remote/model/common/base_response/base_response_model.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

/// ============================================================================
/// LoginBloc — BLoC untuk fitur autentikasi login.
///
/// POLA BOILERPLATE BLOC:
/// 1. Definisikan event di file _event.dart (menggunakan @freezed)
/// 2. Definisikan state di file _state.dart (menggunakan @freezed)
/// 3. Buat handler di constructor menggunakan `on<Event>()`
/// 4. Gunakan event.when() untuk pattern matching
/// 5. Emit state sesuai flow: loading → success/failed
/// ============================================================================
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final AuthService _authService = AuthService();
  final SecureStorageService _secureStorageService = SecureStorageService();

  LoginBloc() : super(const LoginState.initial()) {
    on<LoginEvent>((event, emit) async {
      await event.when(
        login: (userContact, password) async {
          emit(const LoginState.loading());
          final response = await _authService.login(
            userContact: userContact,
            password: password,
          );
          response.when(
            success: (data) {
              _secureStorageService.saveAccessToken(data.data.accessToken);
              _secureStorageService.saveRefreshToken(data.data.refreshToken);
              emit(LoginState.success(data));
            },
            error: (error) => emit(LoginState.failed(error)),
          );
        },
        requestOtp: (userContact) async {
          emit(const LoginState.loading());
          final response = await _authService.requestOtp(
            userContact: userContact,
          );
          response.when(
            success: (data) => emit(LoginState.successOtp(data)),
            error: (error) => emit(LoginState.failed(error)),
          );
        },
      );
    });
  }
}
