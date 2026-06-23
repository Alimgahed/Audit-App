import 'package:flutter/material.dart';
import '../../data/models/engagement_models.dart';

class TaskAssignmentBoardWidget extends StatefulWidget {
  final List<AuditTaskModel> tasks;
  final Function(String taskId, String assignedTo) onAssignTask;
  final VoidCallback onAddNewTaskFromTemplate;

  const TaskAssignmentBoardWidget({
    super.key,
    required this.tasks,
    required this.onAssignTask,
    required this.onAddNewTaskFromTemplate,
  });

  @override
  State<TaskAssignmentBoardWidget> createState() => _TaskAssignmentBoardWidgetState();
}

class _TaskAssignmentBoardWidgetState extends State<TaskAssignmentBoardWidget> {
  // Dummy employees for demo
  final List<Map<String, String>> _employees = [
    {'id': 'EMP-1', 'name': 'أحمد محمد', 'role': 'Manager'},
    {'id': 'EMP-2', 'name': 'سارة علي', 'role': 'Senior Auditor'},
    {'id': 'EMP-3', 'name': 'خالد سعيد', 'role': 'Junior Auditor'},
  ];

  @override
  Widget build(BuildContext context) {
    final unassignedTasks = widget.tasks.where((t) => t.assignedTo.isEmpty).toList();
    final assignedTasks = widget.tasks.where((t) => t.assignedTo.isNotEmpty).toList();

    return Container(
      color: Colors.grey.shade50,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('إسناد المهام وتخطيط الارتباط (Task Assignment & Planning)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6E56), foregroundColor: Colors.white),
                onPressed: widget.onAddNewTaskFromTemplate,
                icon: const Icon(Icons.add_task),
                label: const Text('إضافة مهمة من القالب (Add from Template)'),
              )
            ],
          ),
          const SizedBox(height: 24),

          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Unassigned Tasks
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: const BorderRadius.vertical(top: Radius.circular(12))),
                          child: const Row(
                            children: [
                              Icon(Icons.warning_amber, color: Colors.orange),
                              SizedBox(width: 8),
                              Text('مهام غير مسندة (Unassigned)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: unassignedTasks.length,
                            itemBuilder: (context, index) {
                              return _buildTaskCard(unassignedTasks[index], isAssigned: false);
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                // Assigned Tasks (by Employee)
                Expanded(
                  flex: 2,
                  child: Container(
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade300)),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: const BorderRadius.vertical(top: Radius.circular(12))),
                          child: const Row(
                            children: [
                              Icon(Icons.check_circle_outline, color: Colors.green),
                              SizedBox(width: 8),
                              Text('مهام مسندة (Assigned Tasks)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            ],
                          ),
                        ),
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: assignedTasks.length,
                            itemBuilder: (context, index) {
                              return _buildTaskCard(assignedTasks[index], isAssigned: true);
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildTaskCard(AuditTaskModel task, {required bool isAssigned}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: Colors.grey.shade200)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(child: Text(task.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                Chip(label: Text(task.priority, style: const TextStyle(fontSize: 11)), backgroundColor: task.priority == 'High' ? Colors.red.shade50 : Colors.blue.shade50),
              ],
            ),
            const SizedBox(height: 8),
            Text(task.description, style: TextStyle(color: Colors.grey.shade600, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 16),
            const Divider(),
            if (!isAssigned) ...[
              Row(
                children: [
                  const Text('إسناد إلى: ', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      decoration: const InputDecoration(isDense: true, border: OutlineInputBorder()),
                      hint: const Text('اختر موظفاً'),
                      items: _employees.map((e) {
                        return DropdownMenuItem<String>(
                          value: e['id'],
                          child: Text('${e['name']} (${e['role']})'),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null) widget.onAssignTask(task.id, val);
                      },
                    ),
                  )
                ],
              )
            ] else ...[
              Row(
                children: [
                  const Icon(Icons.person, size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('مسندة إلى: ${_employees.firstWhere((e) => e['id'] == task.assignedTo, orElse: () => {'name': task.assignedTo})['name']}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0F6E56))),
                  const Spacer(),
                  Text('الحالة: ${task.status}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              )
            ]
          ],
        ),
      ),
    );
  }
}
