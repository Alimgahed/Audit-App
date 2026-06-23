import 'package:flutter/material.dart';
import '../../data/models/engagement_models.dart';

class RiskEditorWidget extends StatelessWidget {
  final RiskModel risk;

  const RiskEditorWidget({super.key, required this.risk});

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
                'Risk: ${risk.title}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text('Category: ${risk.category}'),
              Text(
                'Level: ${risk.riskLevel} (Prob: ${risk.probability}, Impact: ${risk.impact})',
              ),
              Text('Description: ${risk.description}'),
              Text('Recommendation: ${risk.recommendation}'),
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
