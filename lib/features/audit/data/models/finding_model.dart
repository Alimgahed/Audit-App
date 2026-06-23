import 'package:freezed_annotation/freezed_annotation.dart';

part 'finding_model.freezed.dart';
part 'finding_model.g.dart';

@freezed
abstract class FindingModel with _$FindingModel {
  const FindingModel._();

  const factory FindingModel({
    required String id,
    required String engagementId,
    required String workingPaperId,
    required String title,
    required String description,
    required String severity, // High, Medium, Low
    required String status, // Open, Closed
  }) = _FindingModel;

  factory FindingModel.fromJson(Map<String, dynamic> json) =>
      _$FindingModelFromJson(json);
}
