// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_program_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuditProgramModel _$AuditProgramModelFromJson(Map<String, dynamic> json) =>
    _AuditProgramModel(
      id: json['id'] as String,
      engagementId: json['engagementId'] as String,
      title: json['title'] as String,
      area: json['area'] as String,
      objective: json['objective'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$AuditProgramModelToJson(_AuditProgramModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'engagementId': instance.engagementId,
      'title': instance.title,
      'area': instance.area,
      'objective': instance.objective,
      'status': instance.status,
    };
