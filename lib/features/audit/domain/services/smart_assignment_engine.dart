import '../../data/models/engagement_models.dart';

class SmartAssignmentEngine {
  /// Assigns tasks intelligently based on required role and current workload.
  /// [tasks] The list of newly generated tasks.
  /// [team] The engagement team members with their roles.
  /// [currentWorkload] A map of { employeeId : openTaskCount }.
  static List<AuditTaskModel> assignTasks({
    required List<AuditTaskModel> tasks,
    required List<EngagementTeamMember> team,
    required Map<String, int> currentWorkload,
  }) {
    List<AuditTaskModel> assignedTasks = [];
    
    // Create a mutable copy of workload to update as we assign tasks
    Map<String, int> workloadTracker = Map.from(currentWorkload);

    for (var task in tasks) {
      // If task is already assigned manually, skip.
      if (task.assignedTo.isNotEmpty) {
        assignedTasks.add(task);
        continue;
      }

      // Step 1: Find all employees matching the Required Role
      final matchingMembers = team.where((m) => m.role == task.requiredRole).toList();

      if (matchingMembers.isEmpty) {
        // Fallback Rule
        assignedTasks.add(task.copyWith(
          assignedTo: '',
          assignmentReason: 'No available employee with required role.',
        ));
        continue;
      }

      // Step 2 & 3: Find employee with lowest workload
      EngagementTeamMember? selectedMember;
      int lowestWorkload = 999999;

      for (var member in matchingMembers) {
        final load = workloadTracker[member.employeeId] ?? 0;
        if (load < lowestWorkload) {
          lowestWorkload = load;
          selectedMember = member;
        }
      }

      if (selectedMember != null) {
        // Step 4: Update workload counter and assign
        workloadTracker[selectedMember.employeeId] = lowestWorkload + 1;
        assignedTasks.add(task.copyWith(
          assignedTo: selectedMember.employeeId,
          assignmentReason: 'Lowest workload among available ${task.requiredRole}s (Load before assignment: $lowestWorkload).',
        ));
      } else {
        assignedTasks.add(task.copyWith(
          assignedTo: '',
          assignmentReason: 'Failed to assign due to workload calculation error.',
        ));
      }
    }

    return assignedTasks;
  }
}
