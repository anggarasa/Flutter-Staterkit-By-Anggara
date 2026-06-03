part of 'login_bloc.dart';

/// ============================================================================
/// LoginState — Definisi state untuk LoginBloc.
///
/// Pola standar: initial → loading → success/failed.
/// Gunakan state.when() atau state.maybeWhen() di BlocBuilder/BlocListener.
/// ============================================================================
@freezed
class LoginState with _$LoginState {
  /// State awal sebelum ada aksi.
  const factory LoginState.initial() = _Initial;

  /// State saat proses berlangsung (tampilkan loading indicator).
  const factory LoginState.loading() = _Loading;

  /// State sukses login dengan data response.
  const factory LoginState.success(LoginResponseModel data) = _Success;

  /// State sukses OTP dengan data response.
  const factory LoginState.successOtp(BaseResponseModel data) = _SuccessOtp;

  /// State gagal dengan informasi error.
  const factory LoginState.failed(NetworkExceptions error) = _Failed;
}
