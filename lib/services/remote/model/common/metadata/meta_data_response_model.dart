import 'package:freezed_annotation/freezed_annotation.dart';

part 'meta_data_response_model.freezed.dart';
part 'meta_data_response_model.g.dart';

/// ============================================================================
/// MetaDataResponseModel — Metadata pagination dari API.
///
/// Digunakan untuk endpoint yang mengembalikan data list dengan pagination.
///
/// Struktur JSON:
/// ```json
/// { "total_data": 100, "total_page": 10, "current_page": 1 }
/// ```
/// ============================================================================
@freezed
abstract class MetaDataResponseModel with _$MetaDataResponseModel {
  const factory MetaDataResponseModel({
    @JsonKey(name: "total_data") required int? totalData,
    @JsonKey(name: "total_page") required int? totalPage,
    @JsonKey(name: "current_page") required int? currentPage,
  }) = _MetaDataResponseModel;

  factory MetaDataResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MetaDataResponseModelFromJson(json);
}
