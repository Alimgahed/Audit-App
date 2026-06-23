import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/audit_file_cubit.dart';
import '../cubit/audit_file_state.dart';
import '../../data/models/engagement_models.dart';
import '../widgets/working_paper_editor_widget.dart';
import '../widgets/finding_editor_widget.dart';
import '../widgets/task_kanban_board_widget.dart';
import '../widgets/risk_editor_widget.dart';
import '../widgets/task_assignment_board_widget.dart';

class AuditFileWorkspacePage extends StatelessWidget {
  final String engagementId;

  const AuditFileWorkspacePage({super.key, required this.engagementId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuditFileCubit()..loadAuditFile(engagementId),
      child: const AuditFileWorkspaceView(),
    );
  }
}

class AuditFileWorkspaceView extends StatelessWidget {
  const AuditFileWorkspaceView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Audit File Workspace')),
      body: BlocBuilder<AuditFileCubit, AuditFileState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: CircularProgressIndicator()),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (message) => Center(child: Text('Error: $message')),
            loaded: (auditFile, risks, findings, tasks, selectedItem) {
              return Row(
                children: [
                  // Left Sidebar
                  SizedBox(
                    width: 300,
                    child: Card(
                      margin: EdgeInsets.zero,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero,
                      ),
                      child: AuditTreeSidebar(
                        auditFile: auditFile,
                        risks: risks,
                        findings: findings,
                        tasks: tasks,
                        selectedItem: selectedItem,
                        onItemSelected: (item) {
                          context.read<AuditFileCubit>().selectItem(item);
                        },
                      ),
                    ),
                  ),
                  const VerticalDivider(width: 1, thickness: 1),
                  // Right Main Area
                  Expanded(
                    child: Container(
                      color: Colors.white,
                      child: _buildMainArea(context, selectedItem, tasks, risks),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildMainArea(BuildContext context, dynamic selectedItem, List<AuditTaskModel> tasks, List<RiskModel> risks) {
    if (selectedItem == null) {
      return const Center(child: Text('Select an item from the sidebar'));
    } else if (selectedItem is WorkingPaperModel) {
      return WorkingPaperEditorWidget(workingPaper: selectedItem);
    } else if (selectedItem is RiskModel) {
      return RiskEditorWidget(risk: selectedItem);
    } else if (selectedItem is FindingModel) {
      return FindingEditorWidget(finding: selectedItem);
    } else if (selectedItem == 'Tasks') {
      return TaskKanbanBoardWidget(tasks: tasks);
    } else if (selectedItem == 'TaskAssignment') {
      return TaskAssignmentBoardWidget(
        tasks: tasks,
        onAssignTask: (taskId, assignedTo) {
          // Dummy print for now, normally calls Cubit
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم إسناد المهمة للموظف: $assignedTo')));
        },
        onAddNewTaskFromTemplate: () {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('سيتم فتح نافذة القوالب لاختيار مهمة جديدة')));
        },
      );
    } else {
      return Center(child: Text('Selected: ${selectedItem.runtimeType}'));
    }
  }
}

class AuditTreeSidebar extends StatelessWidget {
  final AuditFileModel auditFile;
  final List<RiskModel> risks;
  final List<FindingModel> findings;
  final List<AuditTaskModel> tasks;
  final dynamic selectedItem;
  final Function(dynamic) onItemSelected;

  const AuditTreeSidebar({
    super.key,
    required this.auditFile,
    required this.risks,
    required this.findings,
    required this.tasks,
    required this.selectedItem,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.assignment_ind, color: Color(0xFF0F6E56)),
          title: const Text('تخطيط الارتباط وتوزيع المهام', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6E56))),
          selected: selectedItem == 'TaskAssignment',
          selectedTileColor: const Color(0xFF0F6E56).withValues(alpha: 0.1),
          onTap: () => onItemSelected('TaskAssignment'),
        ),
        const Divider(),
        ExpansionTile(
          title: const Text(
            'Audit File',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          initiallyExpanded: true,
          children: auditFile.sections
              .map((section) => _buildSection(section))
              .toList(),
        ),
        ListTile(
          leading: const Icon(Icons.warning_rounded, color: Colors.orange),
          title: const Text('إدارة المخاطر (Risks)', style: TextStyle(fontWeight: FontWeight.bold)),
          selected: selectedItem == 'Risks',
          selectedTileColor: Colors.orange.withValues(alpha: 0.1),
          onTap: () => onItemSelected('Risks'),
        ),
        ExpansionTile(
          title: const Text(
            'Findings',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          children: findings.map((finding) {
            return ListTile(
              title: Text(finding.title),
              selected: selectedItem == finding,
              onTap: () => onItemSelected(finding),
            );
          }).toList(),
        ),
        ListTile(
          title: const Text(
            'Tasks Board',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          selected: selectedItem == 'Tasks',
          onTap: () => onItemSelected('Tasks'),
        ),
      ],
    );
  }

  Widget _buildSection(AuditSection section) {
    return ExpansionTile(
      title: Text(section.title),
      children: [
        ...section.subSections.map(
          (sub) => Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: _buildSection(sub),
          ),
        ),
        ...section.programs.map(
          (program) => ListTile(
            contentPadding: const EdgeInsets.only(left: 32.0),
            title: Text(program.title),
            selected: selectedItem == program,
            onTap: () => onItemSelected(program),
          ),
        ),
        ...section.workingPapers.map(
          (wp) => ListTile(
            contentPadding: const EdgeInsets.only(left: 32.0),
            title: Text(wp.title),
            selected: selectedItem == wp,
            onTap: () => onItemSelected(wp),
          ),
        ),
      ],
    );
  }
}
