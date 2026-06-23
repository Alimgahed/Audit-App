// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finding_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FindingModel _$FindingModelFromJson(Map<String, dynamic> json) =>
    _FindingModel(
      id: json['id'] as String,
      engagementId: json['engagementId'] as String,
      workingPaperId: json['workingPaperId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      severity: json['severity'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$FindingModelToJson(_FindingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'engagementId': instance.engagementId,
      'workingPaperId': instance.workingPaperId,
      'title': instance.title,
      'description': instance.description,
      'severity': instance.severity,
      'status': instance.status,
    };
