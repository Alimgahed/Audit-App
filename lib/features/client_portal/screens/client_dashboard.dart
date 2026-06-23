import 'package:flutter/material.dart';

class ClientDashboard extends StatelessWidget {
  const ClientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Client Portal'),
        backgroundColor: Colors.blueAccent[700],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(context),
            const SizedBox(height: 24),
            Text('Action Required', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildPendingRequestsCard(),
            const SizedBox(height: 24),
            Text('Audit Progress', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            _buildProgressCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 30,
              backgroundColor: Colors.blue,
              child: Icon(Icons.business, size: 30, color: Colors.white),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('TechCorp Global', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('Cooperation Score: 92% (Excellent)', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingRequestsCard() {
    return Card(
      elevation: 2,
      child: Column(
        children: [
          const ListTile(
            leading: Icon(Icons.assignment, color: Colors.orange),
            title: Text('Pending Document Requests (3)'),
          ),
          const Divider(height: 1),
          ListTile(
            title: const Text('Q3 Bank Statements'),
            subtitle: const Text('Due in 2 days'),
            trailing: ElevatedButton(
              onPressed: () {},
              child: const Text('Upload'),
            ),
          ),
          ListTile(
            title: const Text('Board Meeting Minutes'),
            subtitle: const Text('Overdue by 1 day', style: TextStyle(color: Colors.red)),
            trailing: ElevatedButton(
              onPressed: () {},
              child: const Text('Upload'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('Overall Completion'),
                Text('65%', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            const LinearProgressIndicator(
              value: 0.65,
              backgroundColor: Colors.black12,
              color: Colors.blue,
              minHeight: 8,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildProgressStat('Findings', '2 Open'),
                _buildProgressStat('Reports', 'Drafting'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressStat(String title, String value) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.black54)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
