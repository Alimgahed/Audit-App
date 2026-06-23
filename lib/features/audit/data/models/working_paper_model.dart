import 'package:freezed_annotation/freezed_annotation.dart';

part 'working_paper_model.freezed.dart';
part 'working_paper_model.g.dart';

@freezed
abstract class WorkingPaperModel with _$WorkingPaperModel {
  const WorkingPaperModel._();

  const factory WorkingPaperModel({
    required String id,
    required String engagementId,
    required String procedureId,
    required String wpCode,
    required String title,
    required String status,
    required String preparerId,
    String? reviewerId,
  }) = _WorkingPaperModel;

  factory WorkingPaperModel.fromJson(Map<String, dynamic> json) =>
      _$WorkingPaperModelFromJson(json);
}
