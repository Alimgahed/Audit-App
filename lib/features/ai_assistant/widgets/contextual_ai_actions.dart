import 'package:flutter/material.dart';

enum ContextualType {
  workingPaper,
  finding,
  risk,
  report,
  engagement,
}

class ContextualAiActions extends StatelessWidget {
  final ContextualType contextType;
  final String contextId;
  final Function(String actionName) onActionTriggered;

  const ContextualAiActions({
    super.key,
    required this.contextType,
    required this.contextId,
    required this.onActionTriggered,
  });

  List<String> get _actions {
    switch (contextType) {
      case ContextualType.workingPaper:
        return ['Generate Finding', 'Generate Risk', 'Generate Summary'];
      case ContextualType.finding:
        return [
          'Generate Recommendation',
          'Generate Management Response Draft',
          'Generate Corrective Action Plan'
        ];
      case ContextualType.risk:
        return ['Generate Mitigation Plan', 'Generate Control Recommendation'];
      case ContextualType.report:
        return [
          'Generate Executive Summary',
          'Generate Audit Conclusion Draft',
          'Generate Management Summary'
        ];
      case ContextualType.engagement:
        return [
          'Analyze Engagement Health',
          'Generate Engagement Insights',
          'Predict Delays',
          'Identify Bottlenecks'
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome, color: Colors.purple),
                const SizedBox(width: 8),
                Text(
                  'Context-Aware AI Assistant',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[700],
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: _actions.map((action) {
                return ActionChip(
                  label: Text(action),
                  avatar: const Icon(Icons.lightbulb_outline, size: 16),
                  backgroundColor: Colors.purple[50],
                  onPressed: () => onActionTriggered(action),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
