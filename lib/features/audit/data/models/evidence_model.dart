import 'package:freezed_annotation/freezed_annotation.dart';

part 'evidence_model.freezed.dart';
part 'evidence_model.g.dart';

@freezed
abstract class EvidenceModel with _$EvidenceModel {
  const EvidenceModel._();

  const factory EvidenceModel({
    required String id,
    required String workingPaperId,
    required String fileName,
    required String fileUrl,
    required DateTime uploadedAt,
  }) = _EvidenceModel;

  factory EvidenceModel.fromJson(Map<String, dynamic> json) =>
      _$EvidenceModelFromJson(json);
}
