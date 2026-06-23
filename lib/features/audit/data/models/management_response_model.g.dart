// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'management_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ManagementResponseModel _$ManagementResponseModelFromJson(
  Map<String, dynamic> json,
) => _ManagementResponseModel(
  id: json['id'] as String,
  findingId: json['findingId'] as String,
  responseText: json['responseText'] as String,
  managementContact: json['managementContact'] as String,
  dateSubmitted: DateTime.parse(json['dateSubmitted'] as String),
);

Map<String, dynamic> _$ManagementResponseModelToJson(
  _ManagementResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'findingId': instance.findingId,
  'responseText': instance.responseText,
  'managementContact': instance.managementContact,
  'dateSubmitted': instance.dateSubmitted.toIso8601String(),
};
