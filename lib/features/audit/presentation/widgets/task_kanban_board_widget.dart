import 'package:flutter/material.dart';
import '../../data/models/engagement_models.dart';

class TaskKanbanBoardWidget extends StatelessWidget {
  final List<AuditTaskModel> tasks;

  const TaskKanbanBoardWidget({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Task Board', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 16),
          Expanded(
            child: Row(
              children: [
                _buildColumn(
                  context,
                  'To Do',
                  tasks.where((t) => t.status == 'To Do').toList(),
                ),
                _buildColumn(
                  context,
                  'In Progress',
                  tasks.where((t) => t.status == 'In Progress').toList(),
                ),
                _buildColumn(
                  context,
                  'Done',
                  tasks.where((t) => t.status == 'Done').toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildColumn(
    BuildContext context,
    String title,
    List<AuditTaskModel> columnTasks,
  ) {
    return Expanded(
      child: Card(
        color: Colors.grey[100],
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  itemCount: columnTasks.length,
                  itemBuilder: (context, index) {
                    final task = columnTasks[index];
                    return Card(
                      child: ListTile(
                        title: Text(task.title),
                        subtitle: Text(task.assignedTo),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
