import 'package:freezed_annotation/freezed_annotation.dart';

part 'base_response_model.freezed.dart';
part 'base_response_model.g.dart';

/// ============================================================================
/// BaseResponseModel — Model response generik dari API.
///
/// Digunakan untuk endpoint yang mengembalikan response tanpa data spesifik
/// (misalnya: OTP request, delete, update status).
///
/// Struktur JSON:
/// ```json
/// { "status": 200, "data": null, "message": "Success" }
/// ```
/// ============================================================================
@freezed
abstract class BaseResponseModel with _$BaseResponseModel {
  const factory BaseResponseModel({
    @JsonKey(name: "status") required int status,
    @JsonKey(name: "data") required dynamic data,
    @JsonKey(name: "message") required String message,
  }) = _BaseResponseModel;

  factory BaseResponseModel.fromJson(Map<String, dynamic> json) =>
      _$BaseResponseModelFromJson(json);
}
