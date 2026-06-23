import 'package:freezed_annotation/freezed_annotation.dart';

part 'master_data_models.freezed.dart';
part 'master_data_models.g.dart';

@freezed
abstract class SupplierModel with _$SupplierModel {
  const factory SupplierModel({
    required String id,
    required String name,
    required String category, // مكتبات، أدوات نظافة، برمجيات...
    required String contactPerson,
    required String phone,
    required String email,
    required double balance,
  }) = _SupplierModel;

  factory SupplierModel.fromJson(Map<String, dynamic> json) => _$SupplierModelFromJson(json);
}

@freezed
abstract class ThirdPartyModel with _$ThirdPartyModel {
  const factory ThirdPartyModel({
    required String id,
    required String name,
    required String type, // جهة حكومية، مستشارين خارجيين
    required String description,
  }) = _ThirdPartyModel;

  factory ThirdPartyModel.fromJson(Map<String, dynamic> json) => _$ThirdPartyModelFromJson(json);
}
