// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'risk_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RiskModel _$RiskModelFromJson(Map<String, dynamic> json) => _RiskModel(
  id: json['id'] as String,
  engagementId: json['engagementId'] as String,
  title: json['title'] as String,
  description: json['description'] as String,
  category: json['category'] as String,
  likelihood: json['likelihood'] as String,
  impact: json['impact'] as String,
  mitigationPlan: json['mitigationPlan'] as String,
  source: json['source'] as String? ?? 'manual',
  referenceId: json['referenceId'] as String?,
  status: json['status'] as String? ?? 'Open',
  identifiedAt: json['identifiedAt'] == null
      ? null
      : DateTime.parse(json['identifiedAt'] as String),
);

Map<String, dynamic> _$RiskModelToJson(_RiskModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'engagementId': instance.engagementId,
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'likelihood': instance.likelihood,
      'impact': instance.impact,
      'mitigationPlan': instance.mitigationPlan,
      'source': instance.source,
      'referenceId': instance.referenceId,
      'status': instance.status,
      'identifiedAt': instance.identifiedAt?.toIso8601String(),
    };
