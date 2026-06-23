import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchasing_models.freezed.dart';
part 'purchasing_models.g.dart';

@freezed
abstract class SupplierMasterModel with _$SupplierMasterModel {
  const factory SupplierMasterModel({
    required String id,
    required String name,
    required String category, // IT, Furniture, Services, etc.
    required String contactPerson,
    required String phone,
    required String email,
    required String status, // Active, Inactive
  }) = _SupplierMasterModel;

  factory SupplierMasterModel.fromJson(Map<String, dynamic> json) => _$SupplierMasterModelFromJson(json);
}

@freezed
abstract class AssetItemModel with _$AssetItemModel {
  const factory AssetItemModel({
    required String id,
    required String type, // Laptop, Furniture, Equipment
    required String description,
    required String supplierId,
    required String supplierName,
    required double cost,
    required DateTime purchaseDate,
    required String assignedTo, // Employee name or ID
    required String status, // In Use, In Storage, Scrapped
  }) = _AssetItemModel;

  factory AssetItemModel.fromJson(Map<String, dynamic> json) => _$AssetItemModelFromJson(json);
}
