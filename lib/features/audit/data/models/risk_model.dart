import 'package:freezed_annotation/freezed_annotation.dart';

part 'risk_model.freezed.dart';
part 'risk_model.g.dart';

@freezed
abstract class RiskModel with _$RiskModel {
  const RiskModel._();

  const factory RiskModel({
    required String id,
    required String engagementId,
    required String title,
    required String description,
    required String category, // Financial, Operational, Compliance
    required String likelihood, // High, Medium, Low
    required String impact, // High, Medium, Low
    required String mitigationPlan,
    @Default('manual') String source, // 'system' or 'manual'
    String? referenceId, 
    @Default('Open') String status,
    DateTime? identifiedAt,
  }) = _RiskModel;

  factory RiskModel.fromJson(Map<String, dynamic> json) =>
      _$RiskModelFromJson(json);
}
