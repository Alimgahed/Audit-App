// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupplierModel _$SupplierModelFromJson(Map<String, dynamic> json) =>
    _SupplierModel(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      contactPerson: json['contactPerson'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      balance: (json['balance'] as num).toDouble(),
    );

Map<String, dynamic> _$SupplierModelToJson(_SupplierModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category': instance.category,
      'contactPerson': instance.contactPerson,
      'phone': instance.phone,
      'email': instance.email,
      'balance': instance.balance,
    };

_ThirdPartyModel _$ThirdPartyModelFromJson(Map<String, dynamic> json) =>
    _ThirdPartyModel(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      description: json['description'] as String,
    );

Map<String, dynamic> _$ThirdPartyModelToJson(_ThirdPartyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'description': instance.description,
    };
