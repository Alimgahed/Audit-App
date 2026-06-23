import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_program_model.freezed.dart';
part 'audit_program_model.g.dart';

@freezed
abstract class AuditProgramModel with _$AuditProgramModel {
  const AuditProgramModel._();

  const factory AuditProgramModel({
    required String id,
    required String engagementId,
    required String title,
    required String area, // Cash, AP, AR, Inventory
    required String objective,
    required String status, // Not Started, In Progress, Completed
  }) = _AuditProgramModel;

  factory AuditProgramModel.fromJson(Map<String, dynamic> json) =>
      _$AuditProgramModelFromJson(json);
}
