// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_procedure_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuditProcedureModel _$AuditProcedureModelFromJson(Map<String, dynamic> json) =>
    _AuditProcedureModel(
      id: json['id'] as String,
      programId: json['programId'] as String,
      description: json['description'] as String,
      assertion: json['assertion'] as String,
      isCompleted: json['isCompleted'] as bool,
      assignedToId: json['assignedToId'] as String?,
      referenceWp: json['referenceWp'] as String?,
    );

Map<String, dynamic> _$AuditProcedureModelToJson(
  _AuditProcedureModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'programId': instance.programId,
  'description': instance.description,
  'assertion': instance.assertion,
  'isCompleted': instance.isCompleted,
  'assignedToId': instance.assignedToId,
  'referenceWp': instance.referenceWp,
};
