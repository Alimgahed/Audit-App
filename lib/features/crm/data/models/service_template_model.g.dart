// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_template_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServiceStepTemplate _$ServiceStepTemplateFromJson(Map<String, dynamic> json) =>
    _ServiceStepTemplate(
      id: json['id'] as String,
      stepName: json['stepName'] as String,
      defaultAssignedRole: json['defaultAssignedRole'] as String,
      estimatedDurationDays: (json['estimatedDurationDays'] as num).toInt(),
    );

Map<String, dynamic> _$ServiceStepTemplateToJson(
  _ServiceStepTemplate instance,
) => <String, dynamic>{
  'id': instance.id,
  'stepName': instance.stepName,
  'defaultAssignedRole': instance.defaultAssignedRole,
  'estimatedDurationDays': instance.estimatedDurationDays,
};

_ServiceTemplateModel _$ServiceTemplateModelFromJson(
  Map<String, dynamic> json,
) => _ServiceTemplateModel(
  id: json['id'] as String,
  serviceName: json['serviceName'] as String,
  description: json['description'] as String,
  defaultSteps:
      (json['defaultSteps'] as List<dynamic>?)
          ?.map((e) => ServiceStepTemplate.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  category: json['category'] as String,
  contractBoilerplate: json['contractBoilerplate'] as String? ?? '',
);

Map<String, dynamic> _$ServiceTemplateModelToJson(
  _ServiceTemplateModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'serviceName': instance.serviceName,
  'description': instance.description,
  'defaultSteps': instance.defaultSteps,
  'category': instance.category,
  'contractBoilerplate': instance.contractBoilerplate,
};
