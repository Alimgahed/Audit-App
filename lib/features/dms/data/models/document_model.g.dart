// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DocumentModel _$DocumentModelFromJson(Map<String, dynamic> json) =>
    _DocumentModel(
      id: json['id'] as String,
      documentCode: json['documentCode'] as String,
      documentNumber: json['documentNumber'] as String?,
      name: json['name'] as String,
      category: json['category'] as String,
      uploaderId: json['uploaderId'] as String,
      uploadDate: DateTime.parse(json['uploadDate'] as String),
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      expiryDate: json['expiryDate'] == null
          ? null
          : DateTime.parse(json['expiryDate'] as String),
      status: json['status'] as String,
      clientId: json['clientId'] as String?,
      clientName: json['clientName'] as String?,
      engagementId: json['engagementId'] as String?,
      attachmentUrl: json['attachmentUrl'] as String?,
      versions:
          (json['versions'] as List<dynamic>?)
              ?.map(
                (e) => DocumentVersionModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$DocumentModelToJson(_DocumentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'documentCode': instance.documentCode,
      'documentNumber': instance.documentNumber,
      'name': instance.name,
      'category': instance.category,
      'uploaderId': instance.uploaderId,
      'uploadDate': instance.uploadDate.toIso8601String(),
      'startDate': instance.startDate?.toIso8601String(),
      'expiryDate': instance.expiryDate?.toIso8601String(),
      'status': instance.status,
      'clientId': instance.clientId,
      'clientName': instance.clientName,
      'engagementId': instance.engagementId,
      'attachmentUrl': instance.attachmentUrl,
      'versions': instance.versions,
    };

_DocumentVersionModel _$DocumentVersionModelFromJson(
  Map<String, dynamic> json,
) => _DocumentVersionModel(
  id: json['id'] as String,
  versionNumber: json['versionNumber'] as String,
  fileUrl: json['fileUrl'] as String,
  uploadedById: json['uploadedById'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  comments: json['comments'] as String?,
);

Map<String, dynamic> _$DocumentVersionModelToJson(
  _DocumentVersionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'versionNumber': instance.versionNumber,
  'fileUrl': instance.fileUrl,
  'uploadedById': instance.uploadedById,
  'timestamp': instance.timestamp.toIso8601String(),
  'comments': instance.comments,
};
