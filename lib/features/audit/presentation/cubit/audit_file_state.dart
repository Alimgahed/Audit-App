import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/engagement_models.dart';

part 'audit_file_state.freezed.dart';

@freezed
class AuditFileState with _$AuditFileState {
  const factory AuditFileState.initial() = _Initial;
  const factory AuditFileState.loading() = _Loading;
  const factory AuditFileState.loaded({
    required AuditFileModel auditFile,
    required List<RiskModel> risks,
    required List<FindingModel> findings,
    required List<AuditTaskModel> tasks,
    dynamic selectedItem,
  }) = _Loaded;
  const factory AuditFileState.error(String message) = _Error;
}
