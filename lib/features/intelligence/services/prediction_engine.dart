class EngagementPrediction {
  final String engagementId;
  final double likelihoodOfDelay; // 0 to 100%
  final String riskTrend; // "Improving", "Stable", "Deteriorating"
  final String predictedBottleneck;

  const EngagementPrediction({
    required this.engagementId,
    required this.likelihoodOfDelay,
    required this.riskTrend,
    required this.predictedBottleneck,
  });
}

class PredictionEngine {
  /// Predicts the likelihood of an engagement being delayed
  static EngagementPrediction predictDelay({
    required String engagementId,
    required int taskDelays,
    required int openRisks,
    required int pendingDocuments,
    required double clientCooperationScore,
  }) {
    double delayProbability = 0.0;

    // Analyze task delays
    delayProbability += (taskDelays * 5.0);

    // Analyze open risks
    delayProbability += (openRisks * 3.0);

    // Analyze pending docs vs cooperation
    if (clientCooperationScore < 70) {
      delayProbability += (pendingDocuments * 4.0);
    } else {
      delayProbability += (pendingDocuments * 1.5);
    }

    if (delayProbability > 100) delayProbability = 100.0;

    String bottleneck = "Unknown";
    if (pendingDocuments > taskDelays && pendingDocuments > openRisks) {
      bottleneck = "Client Documentation";
    } else if (taskDelays > openRisks) {
      bottleneck = "Internal Resource Capacity";
    } else if (openRisks > 0) {
      bottleneck = "Unresolved Risks";
    } else {
      bottleneck = "None Detected";
    }

    String trend = delayProbability > 50 ? "Deteriorating" : (delayProbability < 20 ? "Improving" : "Stable");

    return EngagementPrediction(
      engagementId: engagementId,
      likelihoodOfDelay: delayProbability,
      riskTrend: trend,
      predictedBottleneck: bottleneck,
    );
  }
}
