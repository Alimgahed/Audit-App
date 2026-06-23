import 'employee_utilization_engine.dart';

class EmployeeAssignmentProfile {
  final String employeeId;
  final String role;
  final String industryExperience;
  final double currentWorkload; // % utilization
  final double historicalPerformanceScore; // 0-100
  final bool isAvailable;

  const EmployeeAssignmentProfile({
    required this.employeeId,
    required this.role,
    required this.industryExperience,
    required this.currentWorkload,
    required this.historicalPerformanceScore,
    required this.isAvailable,
  });
}

class SmartAssignmentEngine {
  /// Ranks employees for a specific task based on the priorities:
  /// 1. Required Role
  /// 2. Availability
  /// 3. Lowest Workload
  /// 4. Best Industry Match
  /// 5. Historical Performance
  static List<EmployeeAssignmentProfile> rankCandidates({
    required List<EmployeeAssignmentProfile> candidates,
    required String requiredRole,
    required String requiredIndustry,
  }) {
    List<EmployeeAssignmentProfile> eligible = candidates.where((c) {
      return c.role == requiredRole && c.isAvailable;
    }).toList();

    eligible.sort((a, b) {
      // 3. Lowest Workload (Ascending)
      if (a.currentWorkload != b.currentWorkload) {
        return a.currentWorkload.compareTo(b.currentWorkload);
      }

      // 4. Best Industry Match (Exact match gets priority)
      bool aMatch = a.industryExperience == requiredIndustry;
      bool bMatch = b.industryExperience == requiredIndustry;
      if (aMatch && !bMatch) return -1;
      if (!aMatch && bMatch) return 1;

      // 5. Historical Performance (Descending)
      return b.historicalPerformanceScore.compareTo(a.historicalPerformanceScore);
    });

    return eligible;
  }
}
