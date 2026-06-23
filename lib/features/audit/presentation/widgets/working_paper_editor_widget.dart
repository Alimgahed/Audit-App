import 'package:flutter/material.dart';
import '../../data/models/engagement_models.dart';

class WorkingPaperEditorWidget extends StatelessWidget {
  final WorkingPaperModel workingPaper;

  const WorkingPaperEditorWidget({super.key, required this.workingPaper});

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
                'Working Paper: ${workingPaper.title}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text('Area: ${workingPaper.area}'),
              Text('Objective: ${workingPaper.objective}'),
              Text('Procedure: ${workingPaper.procedure}'),
              Text('Result: ${workingPaper.result}'),
              Text('Conclusion: ${workingPaper.conclusion}'),
              Text('Status: ${workingPaper.status}'),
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
