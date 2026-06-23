// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'working_paper_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkingPaperModel _$WorkingPaperModelFromJson(Map<String, dynamic> json) =>
    _WorkingPaperModel(
      id: json['id'] as String,
      engagementId: json['engagementId'] as String,
      procedureId: json['procedureId'] as String,
      wpCode: json['wpCode'] as String,
      title: json['title'] as String,
      status: json['status'] as String,
      preparerId: json['preparerId'] as String,
      reviewerId: json['reviewerId'] as String?,
    );

Map<String, dynamic> _$WorkingPaperModelToJson(_WorkingPaperModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'engagementId': instance.engagementId,
      'procedureId': instance.procedureId,
      'wpCode': instance.wpCode,
      'title': instance.title,
      'status': instance.status,
      'preparerId': instance.preparerId,
      'reviewerId': instance.reviewerId,
    };
