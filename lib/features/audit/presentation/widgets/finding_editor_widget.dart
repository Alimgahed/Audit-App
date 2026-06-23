import 'package:flutter/material.dart';
import '../../data/models/engagement_models.dart';

class FindingEditorWidget extends StatelessWidget {
  final FindingModel finding;

  const FindingEditorWidget({super.key, required this.finding});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Finding: ${finding.title}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text('Severity: ${finding.severity}'),
              Text('Description: ${finding.description}'),
              Text('Root Cause: ${finding.rootCause}'),
              Text('Impact: ${finding.impact}'),
              Text('Recommendation: ${finding.recommendation}'),
              Text('Status: ${finding.status}'),
              const Spacer(),
              const Center(
                child: Text(
                  'Editor area coming soon...',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
