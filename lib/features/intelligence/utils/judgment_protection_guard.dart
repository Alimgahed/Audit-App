class JudgmentProtectionGuard {
  /// Defines the strict list of actions that must NEVER be automated.
  /// These require explicit professional judgment and manual approval via workflow.
  static const List<String> _restrictedActions = [
    'audit_opinion',
    'materiality',
    'final_risk_acceptance',
    'finding_closure',
    'working_paper_approval',
    'partner_sign_off',
    'final_report_approval',
    'audit_opinion_issuance',
  ];

  /// Checks if an action is restricted from being automated.
  /// Returns true if the action requires manual human approval.
  static bool requiresHumanApproval(String actionId) {
    return _restrictedActions.contains(actionId.toLowerCase());
  }

  /// Attempts to execute an automated action. Throws an exception if it's restricted.
  static void enforceProtection(String actionId, void Function() onExecute) {
    if (requiresHumanApproval(actionId)) {
      throw Exception(
        'PROFESSIONAL JUDGMENT PROTECTION: The action "$actionId" cannot be automated. '
        'It requires explicit human approval following the firm\'s approval workflow.',
      );
    }
    // If not restricted, allow execution
    onExecute();
  }
}
