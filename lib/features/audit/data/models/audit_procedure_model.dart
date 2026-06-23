import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_procedure_model.freezed.dart';
part 'audit_procedure_model.g.dart';

@freezed
abstract class AuditProcedureModel with _$AuditProcedureModel {
  const AuditProcedureModel._();

  const factory AuditProcedureModel({
    required String id,
    required String programId,
    required String description,
    required String assertion, // Existence, Completeness, Accuracy, Valuation
    required bool isCompleted,
    String? assignedToId,
    String? referenceWp,
  }) = _AuditProcedureModel;

  factory AuditProcedureModel.fromJson(Map<String, dynamic> json) =>
      _$AuditProcedureModelFromJson(json);
}
