part of 'audit_board_cubit.dart';

@freezed
class AuditBoardState with _$AuditBoardState {
  const factory AuditBoardState.initial() = _Initial;
  const factory AuditBoardState.loading() = _Loading;
  const factory AuditBoardState.loaded(
    List<RiskModel> risks,
    List<AuditProgramModel> programs,
    List<AuditProcedureModel> procedures,
    List<EvidenceModel> evidence,
    List<ReviewNoteModel> notes,
  ) = _Loaded;
  const factory AuditBoardState.error(String message) = _Error;
}
