import '../models/scoring_models.dart';

class ScoringEngine {
  /// Calculates the Audit Health Score for an engagement
  static AuditHealthScore calculateAuditHealth({
    required String engagementId,
    required int missingDocuments,
    required int overdueTasks,
    required int openFindings,
    required int criticalRisks,
    required int pendingApprovals,
    required int delayedClientResponses,
    required int incompleteWorkingPapers,
  }) {
    // Base score is 100
    double score = 100.0;

    // Deductions based on severity
    score -= (missingDocuments * 2.0);
    score -= (overdueTasks * 1.5);
    score -= (openFindings * 3.0);
    score -= (criticalRisks * 10.0);
    score -= (pendingApprovals * 1.0);
    score -= (delayedClientResponses * 2.5);
    score -= (incompleteWorkingPapers * 2.0);

    // Floor at 0
    if (score < 0) score = 0;

    return AuditHealthScore(
      engagementId: engagementId,
      score: score,
      status: AuditHealthScore.determineStatus(score),
      missingDocuments: missingDocuments,
      overdueTasks: overdueTasks,
      openFindings: openFindings,
      criticalRisks: criticalRisks,
      pendingApprovals: pendingApprovals,
    );
  }

  /// Calculates the Client Cooperation Score
  static ClientCooperationScore calculateClientCooperation({
    required String clientId,
    required int documentsRequested,
    required int documentsSubmitted,
    required int documentsOnTime,
    required int documentsRejected,
    required int overdueResponses,
  }) {
    if (documentsRequested == 0) {
      return ClientCooperationScore(
        clientId: clientId,
        score: 100.0,
        documentsRequested: 0,
        documentsSubmitted: 0,
        documentsOnTime: 0,
        documentsRejected: 0,
        overdueResponses: 0,
      );
    }

    double submissionRatio = documentsSubmitted / documentsRequested;
    double onTimeRatio = documentsSubmitted > 0 ? documentsOnTime / documentsSubmitted : 0;
    
    // Base formula
    double score = (submissionRatio * 50) + (onTimeRatio * 50);

    // Penalties
    score -= (documentsRejected * 2.0);
    score -= (overdueResponses * 3.0);

    if (score < 0) score = 0;
    if (score > 100) score = 100;

    return ClientCooperationScore(
      clientId: clientId,
      score: score,
      documentsRequested: documentsRequested,
      documentsSubmitted: documentsSubmitted,
      documentsOnTime: documentsOnTime,
      documentsRejected: documentsRejected,
      overdueResponses: overdueResponses,
    );
  }
}
