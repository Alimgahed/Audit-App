import 'package:flutter/material.dart';

class GlobalAssistantFab extends StatelessWidget {
  final VoidCallback onPressed;

  const GlobalAssistantFab({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        _showAssistantBottomSheet(context);
        onPressed();
      },
      icon: const Icon(Icons.auto_awesome),
      label: const Text('Smart Assistant'),
      backgroundColor: Colors.purple,
      foregroundColor: Colors.white,
    );
  }

  void _showAssistantBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: 400,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.auto_awesome, color: Colors.purple, size: 28),
                  const SizedBox(width: 8),
                  Text(
                    'Global Smart Assistant',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              const Divider(),
              const SizedBox(height: 8),
              const Text('How can I help you today?'),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    _buildOption(context, Icons.search, 'Search Audit Data'),
                    _buildOption(context, Icons.warning_amber, 'Explain Risks'),
                    _buildOption(context, Icons.summarize, 'Summarize Engagements'),
                    _buildOption(context, Icons.find_in_page, 'Find Missing Documents'),
                    _buildOption(context, Icons.lightbulb, 'Explain Findings'),
                    _buildOption(context, Icons.person_add, 'Suggest Assignments'),
                    _buildOption(context, Icons.create, 'Generate Audit Content'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOption(BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: Colors.purple[400]),
      title: Text(title),
      onTap: () {
        // Handle option selection
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Executing: $title... (Simulated)')),
        );
      },
    );
  }
}
