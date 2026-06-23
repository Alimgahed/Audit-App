// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'evidence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EvidenceModel _$EvidenceModelFromJson(Map<String, dynamic> json) =>
    _EvidenceModel(
      id: json['id'] as String,
      workingPaperId: json['workingPaperId'] as String,
      fileName: json['fileName'] as String,
      fileUrl: json['fileUrl'] as String,
      uploadedAt: DateTime.parse(json['uploadedAt'] as String),
    );

Map<String, dynamic> _$EvidenceModelToJson(_EvidenceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workingPaperId': instance.workingPaperId,
      'fileName': instance.fileName,
      'fileUrl': instance.fileUrl,
      'uploadedAt': instance.uploadedAt.toIso8601String(),
    };
