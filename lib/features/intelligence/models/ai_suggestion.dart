enum SuggestionType {
  findingDraft,
  riskIdentification,
  recommendation,
  executiveSummary,
  workloadReassignment,
  mitigationPlan,
}

class AiSuggestion {
  final String id;
  final SuggestionType type;
  final String content;
  final String contextId; // The ID of the related working paper, risk, etc.
  final DateTime generatedAt;
  final bool isApplied;

  const AiSuggestion({
    required this.id,
    required this.type,
    required this.content,
    required this.contextId,
    required this.generatedAt,
    this.isApplied = false,
  });
}
