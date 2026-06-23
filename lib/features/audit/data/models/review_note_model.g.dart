// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review_note_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReviewNoteModel _$ReviewNoteModelFromJson(Map<String, dynamic> json) =>
    _ReviewNoteModel(
      id: json['id'] as String,
      workingPaperId: json['workingPaperId'] as String,
      reviewerId: json['reviewerId'] as String,
      noteText: json['noteText'] as String,
      isResolved: json['isResolved'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      resolutionText: json['resolutionText'] as String?,
    );

Map<String, dynamic> _$ReviewNoteModelToJson(_ReviewNoteModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'workingPaperId': instance.workingPaperId,
      'reviewerId': instance.reviewerId,
      'noteText': instance.noteText,
      'isResolved': instance.isResolved,
      'createdAt': instance.createdAt.toIso8601String(),
      'resolutionText': instance.resolutionText,
    };
