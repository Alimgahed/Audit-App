import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_model.freezed.dart';
part 'document_model.g.dart';

@freezed
abstract class DocumentModel with _$DocumentModel {
  const DocumentModel._();
  
  const factory DocumentModel({
    required String id,
    required String documentCode,
    String? documentNumber, // CR Number, VAT Number
    required String name,
    required String category, // Working Paper, Contract, ID, Financial Statement, VAT, CR
    required String uploaderId,
    required DateTime uploadDate,
    DateTime? startDate,
    DateTime? expiryDate,
    required String status, // Draft, Approved, Archived, Expired
    String? clientId,
    String? clientName,
    String? engagementId,
    String? attachmentUrl,
    @Default([]) List<DocumentVersionModel> versions,
  }) = _DocumentModel;

  factory DocumentModel.fromJson(Map<String, dynamic> json) => _$DocumentModelFromJson(json);
}

@freezed
abstract class DocumentVersionModel with _$DocumentVersionModel {
  const DocumentVersionModel._();
  
  const factory DocumentVersionModel({
    required String id,
    required String versionNumber,
    required String fileUrl,
    required String uploadedById,
    required DateTime timestamp,
    String? comments,
  }) = _DocumentVersionModel;

  factory DocumentVersionModel.fromJson(Map<String, dynamic> json) => _$DocumentVersionModelFromJson(json);
}
