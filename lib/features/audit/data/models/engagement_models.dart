import 'package:freezed_annotation/freezed_annotation.dart';

part 'engagement_models.freezed.dart';
part 'engagement_models.g.dart';

@freezed
abstract class EngagementTeamMember with _$EngagementTeamMember {
  const factory EngagementTeamMember({
    required String employeeId,
    required String name,
    required String role, // e.g. 'Manager', 'Senior Auditor', 'Auditor', 'Assistant Auditor'
  }) = _EngagementTeamMember;

  factory EngagementTeamMember.fromJson(Map<String, dynamic> json) =>
      _$EngagementTeamMemberFromJson(json);
}

@freezed
abstract class EngagementModel with _$EngagementModel {
  const factory EngagementModel({
    required String id,
    required String clientId,
    String? contractId,
    String? serviceId, // NEW: Linked CRM Service
    required String name,
    required String status,
    required DateTime startDate,
    required DateTime endDate,
    required List<EngagementTeamMember> teamMembers,
  }) = _EngagementModel;

  factory EngagementModel.fromJson(Map<String, dynamic> json) =>
      _$EngagementModelFromJson(json);
}

@freezed
abstract class AuditFileModel with _$AuditFileModel {
  const factory AuditFileModel({
    required String id,
    required String engagementId,
    required List<AuditSection> sections,
  }) = _AuditFileModel;

  factory AuditFileModel.fromJson(Map<String, dynamic> json) =>
      _$AuditFileModelFromJson(json);
}

@freezed
abstract class AuditSection with _$AuditSection {
  const factory AuditSection({
    required String id,
    required String title,
    @Default([]) List<AuditSection> subSections,
    @Default([]) List<AuditProgram> programs,
    @Default([]) List<WorkingPaperModel> workingPapers,
  }) = _AuditSection;

  factory AuditSection.fromJson(Map<String, dynamic> json) =>
      _$AuditSectionFromJson(json);
}

@freezed
abstract class AuditProgram with _$AuditProgram {
  const factory AuditProgram({
    required String id,
    required String title,
    required List<String> procedures,
  }) = _AuditProgram;

  factory AuditProgram.fromJson(Map<String, dynamic> json) =>
      _$AuditProgramFromJson(json);
}

@freezed
abstract class AuditTaskModel with _$AuditTaskModel {
  const factory AuditTaskModel({
    required String id,
    required String engagementId,
    required String title,
    required String description,
    required String priority,
    required DateTime plannedStart,
    required DateTime plannedEnd,
    required String status,
    required double progress,
    required String assignedTo,
    required String assignedBy,
    required String requiredRole,
    required double estimatedHours,
    required String category,
    required int dueDays,
    String? assignmentReason,
  }) = _AuditTaskModel;

  factory AuditTaskModel.fromJson(Map<String, dynamic> json) =>
      _$AuditTaskModelFromJson(json);
}

@freezed
abstract class RiskModel with _$RiskModel {
  const factory RiskModel({
    required String id,
    required String title,
    required String category,
    required String probability,
    required String impact,
    required String riskLevel,
    required String description,
    required String recommendation,
    @Default('manual') String source, // 'system' or 'manual'
    String? referenceId, // Linked CRM document/service
    @Default('Open') String status,
    DateTime? identifiedAt,
  }) = _RiskModel;

  factory RiskModel.fromJson(Map<String, dynamic> json) =>
      _$RiskModelFromJson(json);
}

@freezed
abstract class WorkingPaperModel with _$WorkingPaperModel {
  const factory WorkingPaperModel({
    required String id,
    required String title,
    required String area,
    required String objective,
    required String procedure,
    required String result,
    required String conclusion,
    required String status,
  }) = _WorkingPaperModel;

  factory WorkingPaperModel.fromJson(Map<String, dynamic> json) =>
      _$WorkingPaperModelFromJson(json);
}

@freezed
abstract class FindingModel with _$FindingModel {
  const factory FindingModel({
    required String id,
    required String title,
    required String description,
    required String severity,
    required String rootCause,
    required String impact,
    required String recommendation,
    required String responsibleDepartment,
    required DateTime targetDate,
    required String status,
  }) = _FindingModel;

  factory FindingModel.fromJson(Map<String, dynamic> json) =>
      _$FindingModelFromJson(json);
}

@freezed
abstract class CorrectiveActionModel with _$CorrectiveActionModel {
  const factory CorrectiveActionModel({
    required String id,
    required String findingId,
    required String status,
    required String description,
  }) = _CorrectiveActionModel;

  factory CorrectiveActionModel.fromJson(Map<String, dynamic> json) =>
      _$CorrectiveActionModelFromJson(json);
}
