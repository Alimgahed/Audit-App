import 'dart:math';
import '../models/scoring_models.dart';
import '../../hr/services/employee_utilization_engine.dart';
import '../../hr/services/smart_assignment_engine.dart';

class IntelligenceDemoDataProvider {
  static final Random _random = Random(42); // Seeded for consistent demo data

  static List<AuditHealthScore> generateMockAuditHealthScores() {
    return List.generate(10, (index) {
      double score = 50 + _random.nextDouble() * 50; // 50 to 100
      int missing = _random.nextInt(3);
      int overdue = _random.nextInt(5);
      int findings = _random.nextInt(8);
      int criticalRisks = score < 70 ? _random.nextInt(2) + 1 : 0;
      
      return AuditHealthScore(
        engagementId: 'ENG-2026-${1000 + index}',
        score: score,
        status: AuditHealthScore.determineStatus(score),
        missingDocuments: missing,
        overdueTasks: overdue,
        openFindings: findings,
        criticalRisks: criticalRisks,
        pendingApprovals: _random.nextInt(4),
      );
    });
  }

  static List<ClientCooperationScore> generateMockClientCooperationScores() {
    List<String> clients = [
      'TechCorp Global', 'HealthPlus Systems', 'Retail Giant LLC',
      'Finance Hub Bank', 'EduTech Solutions'
    ];
    
    return clients.map((client) {
      int requested = 50 + _random.nextInt(100);
      double submitRatio = 0.6 + _random.nextDouble() * 0.4;
      int submitted = (requested * submitRatio).round();
      int onTime = (submitted * (0.5 + _random.nextDouble() * 0.5)).round();
      int rejected = _random.nextInt((submitted * 0.1).ceil() + 1);
      int overdue = requested - submitted;

      double score = (submitted / requested * 50) + (submitted > 0 ? onTime / submitted * 50 : 0);
      score -= (rejected * 2.0) + (overdue * 3.0);
      if (score < 0) score = 0;

      return ClientCooperationScore(
        clientId: client,
        score: score,
        documentsRequested: requested,
        documentsSubmitted: submitted,
        documentsOnTime: onTime,
        documentsRejected: rejected,
        overdueResponses: overdue,
      );
    }).toList();
  }

  static List<EmployeeUtilization> generateMockEmployeeUtilization() {
    List<String> names = ['Ahmed', 'Sara', 'Omar', 'Nour', 'Khaled', 'Laila'];
    return names.map((name) {
      double capacity = 160;
      double assigned = 100 + _random.nextDouble() * 80; // 100 to 180
      double completed = assigned * (0.7 + _random.nextDouble() * 0.3);
      double billable = completed * 0.8;

      double util = (assigned / capacity) * 100;
      UtilizationStatus status = util < 70 ? UtilizationStatus.underutilized 
          : util <= 100 ? UtilizationStatus.balanced 
          : UtilizationStatus.overloaded;

      return EmployeeUtilization(
        employeeId: name,
        assignedHours: assigned,
        completedHours: completed,
        billableHours: billable,
        utilizationPercentage: util,
        status: status,
      );
    }).toList();
  }
}
