enum ApprovalRole {
  auditor,
  seniorAuditor,
  manager,
  partner,
}

enum ApprovalStatus {
  pending,
  underReview,
  approved,
  rejected,
}

class ApprovalStep {
  final ApprovalRole role;
  final ApprovalStatus status;
  final String? approverId;
  final DateTime? dateApproved;
  final String? comments;

  const ApprovalStep({
    required this.role,
    this.status = ApprovalStatus.pending,
    this.approverId,
    this.dateApproved,
    this.comments,
  });

  ApprovalStep copyWith({
    ApprovalStatus? status,
    String? approverId,
    DateTime? dateApproved,
    String? comments,
  }) {
    return ApprovalStep(
      role: role,
      status: status ?? this.status,
      approverId: approverId ?? this.approverId,
      dateApproved: dateApproved ?? this.dateApproved,
      comments: comments ?? this.comments,
    );
  }
}

class ApprovalWorkflow {
  final String entityId; // e.g., Finding ID, Working Paper ID
  final String entityType; // e.g., 'finding', 'working_paper'
  final List<ApprovalStep> steps;

  const ApprovalWorkflow({
    required this.entityId,
    required this.entityType,
    required this.steps,
  });

  /// Factory for the standard strict workflow
  factory ApprovalWorkflow.standard(String entityId, String entityType) {
    return ApprovalWorkflow(
      entityId: entityId,
      entityType: entityType,
      steps: const [
        ApprovalStep(role: ApprovalRole.auditor),
        ApprovalStep(role: ApprovalRole.seniorAuditor),
        ApprovalStep(role: ApprovalRole.manager),
        ApprovalStep(role: ApprovalRole.partner),
      ],
    );
  }

  bool get isFullyApproved {
    return steps.every((step) => step.status == ApprovalStatus.approved);
  }

  ApprovalRole? get currentPendingRole {
    for (var step in steps) {
      if (step.status == ApprovalStatus.pending || step.status == ApprovalStatus.underReview) {
        return step.role;
      }
    }
    return null;
  }
}
