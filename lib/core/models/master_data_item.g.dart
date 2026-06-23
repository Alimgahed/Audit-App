// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MasterDataItem _$MasterDataItemFromJson(Map<String, dynamic> json) =>
    _MasterDataItem(
      id: json['id'] as String,
      code: json['code'] as String,
      nameEn: json['nameEn'] as String,
      nameAr: json['nameAr'] as String,
      isActive: json['isActive'] as bool? ?? true,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$MasterDataItemToJson(_MasterDataItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'code': instance.code,
      'nameEn': instance.nameEn,
      'nameAr': instance.nameAr,
      'isActive': instance.isActive,
      'description': instance.description,
    };
