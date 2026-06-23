import 'package:freezed_annotation/freezed_annotation.dart';

part 'management_response_model.freezed.dart';
part 'management_response_model.g.dart';

@freezed
abstract class ManagementResponseModel with _$ManagementResponseModel {
  const ManagementResponseModel._();

  const factory ManagementResponseModel({
    required String id,
    required String findingId,
    required String responseText,
    required String managementContact,
    required DateTime dateSubmitted,
  }) = _ManagementResponseModel;

  factory ManagementResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ManagementResponseModelFromJson(json);
}
