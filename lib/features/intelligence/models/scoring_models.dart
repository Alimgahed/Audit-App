enum HealthStatus {
  healthy,
  attentionNeeded,
  highRisk,
  critical,
}

class AuditHealthScore {
  final String engagementId;
  final double score; // 0 to 100
  final HealthStatus status;
  final int missingDocuments;
  final int overdueTasks;
  final int openFindings;
  final int criticalRisks;
  final int pendingApprovals;

  const AuditHealthScore({
    required this.engagementId,
    required this.score,
    required this.status,
    required this.missingDocuments,
    required this.overdueTasks,
    required this.openFindings,
    required this.criticalRisks,
    required this.pendingApprovals,
  });

  static HealthStatus determineStatus(double score) {
    if (score >= 90) return HealthStatus.healthy;
    if (score >= 70) return HealthStatus.attentionNeeded;
    if (score >= 50) return HealthStatus.highRisk;
    return HealthStatus.critical;
  }
}

class ClientCooperationScore {
  final String clientId;
  final double score; // 0 to 100
  final int documentsRequested;
  final int documentsSubmitted;
  final int documentsOnTime;
  final int documentsRejected;
  final int overdueResponses;

  const ClientCooperationScore({
    required this.clientId,
    required this.score,
    required this.documentsRequested,
    required this.documentsSubmitted,
    required this.documentsOnTime,
    required this.documentsRejected,
    required this.overdueResponses,
  });
}
