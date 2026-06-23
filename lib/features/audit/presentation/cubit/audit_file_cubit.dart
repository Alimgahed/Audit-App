import 'package:flutter_bloc/flutter_bloc.dart';
import 'audit_file_state.dart';
import '../../data/models/engagement_models.dart';
import '../../../../core/utils/dummy_data_generator.dart';
import '../../domain/services/engagement_generator_service.dart';

class AuditFileCubit extends Cubit<AuditFileState> {
  AuditFileCubit() : super(const AuditFileState.initial());

  void loadAuditFile(String engagementId) async {
    emit(const AuditFileState.loading());
    try {
      final engagement = DummyDataGenerator.engagements.firstWhere((e) => e.id == engagementId);
      final client = DummyDataGenerator.clients.firstWhere((c) => c.id == engagement.clientId);
      
      final dummyRisks = DummyDataGenerator.risks.toList();
      
      // 1. Generate System Risks
      final clientRiskProfile = client.calculatedRiskProfile;
      if (clientRiskProfile.riskFactors.isNotEmpty) {
        for (var factor in clientRiskProfile.riskFactors) {
          dummyRisks.add(RiskModel(
            id: 'sys_${factor.hashCode}',
            title: factor,
            category: 'الامتثال القانوني (System)',
            probability: 'مرتفع',
            impact: 'مرتفع',
            riskLevel: clientRiskProfile.riskLevel,
            description: 'تم التعرف على هذا الخطر تلقائياً بواسطة النظام بناءً على المستندات الرسمية للعميل.',
            recommendation: 'تحديث المستندات المنتهية وتصحيح أوضاع الامتثال.',
            source: 'system',
            identifiedAt: DateTime.now(),
          ));
        }
      }

      final dummyFindings = DummyDataGenerator.findings;
      final dummyTasks = DummyDataGenerator.tasks.where((t) => t.engagementId == engagementId).toList();
      
      // 2. Generate Audit File Sections based on CRM Service Steps
      // In a real app, engagement.serviceId would link to the specific service.
      // Here we just pick the first service from the client for demonstration.
      List<AuditSection> sections = [];
      if (client.services.isNotEmpty) {
        final service = client.services.first;
        sections = service.steps.map((step) {
          return AuditSection(
            id: 'sec_${step.id}',
            title: step.stepName,
            subSections: [],
            programs: [],
            workingPapers: [],
          );
        }).toList();
      }

      final dummyAuditFile = EngagementGeneratorService.generateAuditFile(engagementId, sections.isEmpty ? [] : sections);

      emit(
        AuditFileState.loaded(
          auditFile: dummyAuditFile,
          risks: dummyRisks,
          findings: dummyFindings,
          tasks: dummyTasks,
        ),
      );
    } catch (e) {
      emit(AuditFileState.error(e.toString()));
    }
  }

  void selectItem(dynamic item) {
    state.maybeWhen(
      loaded: (auditFile, risks, findings, tasks, _) {
        emit(
          AuditFileState.loaded(
            auditFile: auditFile,
            risks: risks,
            findings: findings,
            tasks: tasks,
            selectedItem: item,
          ),
        );
      },
      orElse: () {},
    );
  }
}
