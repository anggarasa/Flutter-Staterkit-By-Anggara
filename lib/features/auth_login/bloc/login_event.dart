part of 'login_bloc.dart';

/// ============================================================================
/// LoginEvent — Definisi event untuk LoginBloc.
///
/// Setiap event merepresentasikan aksi yang dapat dilakukan user.
/// Gunakan named constructor untuk setiap aksi.
/// ============================================================================
@freezed
abstract class LoginEvent with _$LoginEvent {
  /// Event login dengan email/whatsapp dan password.
  const factory LoginEvent.login({
    required String userContact,
    required String password,
  }) = _Login;

  /// Event request OTP untuk verifikasi.
  const factory LoginEvent.requestOtp({
    required String userContact,
  }) = _RequestOtp;
}
