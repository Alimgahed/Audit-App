// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'purchasing_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupplierMasterModel _$SupplierMasterModelFromJson(Map<String, dynamic> json) =>
    _SupplierMasterModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      contactPerson: json['contactPerson'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$SupplierMasterModelToJson(
  _SupplierMasterModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': instance.category,
  'contactPerson': instance.contactPerson,
  'phone': instance.phone,
  'email': instance.email,
  'status': instance.status,
};

_AssetItemModel _$AssetItemModelFromJson(Map<String, dynamic> json) =>
    _AssetItemModel(
      id: json['id'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
      supplierId: json['supplierId'] as String,
      supplierName: json['supplierName'] as String,
      cost: (json['cost'] as num).toDouble(),
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
      assignedTo: json['assignedTo'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$AssetItemModelToJson(_AssetItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'description': instance.description,
      'supplierId': instance.supplierId,
      'supplierName': instance.supplierName,
      'cost': instance.cost,
      'purchaseDate': instance.purchaseDate.toIso8601String(),
      'assignedTo': instance.assignedTo,
      'status': instance.status,
    };
