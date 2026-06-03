import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:app_starterkit/services/remote/model/common/metadata/meta_data_response_model.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

/// ============================================================================
/// LoginResponseModel — Model response untuk endpoint login.
///
/// Contoh JSON:
/// ```json
/// {
///   "status": 200,
///   "message": "Login berhasil",
///   "data": {
///     "access_token": "eyJ...",
///     "refresh_token": "eyJ..."
///   },
///   "metadata": { "total_data": 1 }
/// }
/// ```
///
/// CARA MEMBUAT MODEL BARU:
/// 1. Buat file `<nama>_response_model.dart` di folder `model/<domain>/`
/// 2. Gunakan @freezed dan @JsonKey untuk mapping field
/// 3. Tambahkan part directive untuk .freezed.dart dan .g.dart
/// 4. Jalankan: dart run build_runner build --delete-conflicting-outputs
/// ============================================================================
@freezed
abstract class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel({
    @JsonKey(name: "status") required int status,
    @JsonKey(name: "message") required String message,
    @JsonKey(name: "data") required LoginResponseData data,
    @JsonKey(name: "metadata") required MetaDataResponseModel? metadata,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}

@freezed
abstract class LoginResponseData with _$LoginResponseData {
  const factory LoginResponseData({
    @JsonKey(name: "access_token") required String accessToken,
    @JsonKey(name: "refresh_token") required String refreshToken,
  }) = _LoginResponseData;

  factory LoginResponseData.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseDataFromJson(json);
}
