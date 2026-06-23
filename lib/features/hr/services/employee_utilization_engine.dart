enum UtilizationStatus {
  underutilized,
  balanced,
  overloaded,
}

class EmployeeUtilization {
  final String employeeId;
  final double assignedHours;
  final double completedHours;
  final double billableHours;
  final double utilizationPercentage;
  final UtilizationStatus status;

  const EmployeeUtilization({
    required this.employeeId,
    required this.assignedHours,
    required this.completedHours,
    required this.billableHours,
    required this.utilizationPercentage,
    required this.status,
  });
}

class EmployeeUtilizationEngine {
  /// Calculates utilization based on a standard 40-hour work week (160 hours/month roughly)
  static EmployeeUtilization calculateUtilization({
    required String employeeId,
    required double assignedHours,
    required double completedHours,
    required double billableHours,
    required double totalCapacityHours, // e.g. 160 for a month
  }) {
    double utilization = 0.0;
    if (totalCapacityHours > 0) {
      utilization = (assignedHours / totalCapacityHours) * 100;
    }

    UtilizationStatus status;
    if (utilization < 70) {
      status = UtilizationStatus.underutilized;
    } else if (utilization <= 100) {
      status = UtilizationStatus.balanced;
    } else {
      status = UtilizationStatus.overloaded;
    }

    return EmployeeUtilization(
      employeeId: employeeId,
      assignedHours: assignedHours,
      completedHours: completedHours,
      billableHours: billableHours,
      utilizationPercentage: utilization,
      status: status,
    );
  }
}
