import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/models/risk_model.dart';
import '../../data/models/audit_program_model.dart';
import '../../data/models/audit_procedure_model.dart';
import '../../data/models/evidence_model.dart';
import '../../data/models/review_note_model.dart';
import '../../../../core/utils/dummy_data_generator.dart';

part 'audit_board_cubit.freezed.dart';
part 'audit_board_state.dart';

class AuditBoardCubit extends Cubit<AuditBoardState> {
  AuditBoardCubit() : super(const AuditBoardState.loaded([], [], [], [], []));

  void loadBoardData(String engagementId) {
    try {
      final engagement = DummyDataGenerator.engagements.firstWhere((e) => e.id == engagementId);
      final client = DummyDataGenerator.clients.firstWhere((c) => c.id == engagement.clientId);
      
      List<RiskModel> risks = [];
      
      final clientRiskProfile = client.calculatedRiskProfile;
      if (clientRiskProfile.riskFactors.isNotEmpty) {
        for (var factor in clientRiskProfile.riskFactors) {
          risks.add(RiskModel(
            id: 'sys_${factor.hashCode}',
            engagementId: engagementId,
            title: factor,
            category: 'الامتثال القانوني (System)',
            likelihood: 'High',
            impact: 'High',
            mitigationPlan: 'تحديث المستندات المنتهية وتصحيح أوضاع الامتثال.',
            description: 'تم التعرف على هذا الخطر تلقائياً بواسطة النظام بناءً على المستندات الرسمية للعميل.',
            source: 'system',
            identifiedAt: DateTime.now(),
          ));
        }
      }

      // Generate programs from CRM service steps
      List<AuditProgramModel> programs = [];
      if (client.services.isNotEmpty) {
        final service = client.services.first;
        programs = service.steps.map((step) {
          return AuditProgramModel(
            id: 'prog_${step.id}',
            engagementId: engagementId,
            title: step.stepName,
            area: service.serviceName,
            objective: 'تنفيذ خطوة ${step.stepName}',
            status: 'Pending',
          );
        }).toList();
      }

      emit(AuditBoardState.loaded(risks, programs, [], [], []));
    } catch (e) {
      emit(AuditBoardState.error('Failed to load board: $e'));
    }
  }

  void addRisk(RiskModel risk) {
    state.maybeWhen(
      loaded: (risks, programs, procedures, evidence, notes) {
        emit(
          AuditBoardState.loaded(
            [...risks, risk],
            programs,
            procedures,
            evidence,
            notes,
          ),
        );
      },
      orElse: () {},
    );
  }

  void addProgram(AuditProgramModel program) {
    state.maybeWhen(
      loaded: (risks, programs, procedures, evidence, notes) {
        emit(
          AuditBoardState.loaded(
            risks,
            [...programs, program],
            procedures,
            evidence,
            notes,
          ),
        );
      },
      orElse: () {},
    );
  }

  void addProcedure(AuditProcedureModel procedure) {
    state.maybeWhen(
      loaded: (risks, programs, procedures, evidence, notes) {
        emit(
          AuditBoardState.loaded(
            risks,
            programs,
            [...procedures, procedure],
            evidence,
            notes,
          ),
        );
      },
      orElse: () {},
    );
  }
}
