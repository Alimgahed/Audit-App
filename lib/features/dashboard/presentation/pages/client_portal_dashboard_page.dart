import 'package:flutter/material.dart';
import '../../../../core/utils/dummy_data_generator.dart';

class ClientPortalDashboardPage extends StatelessWidget {
  const ClientPortalDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final client = DummyDataGenerator.clients.isNotEmpty ? DummyDataGenerator.clients.first : null;
    if (client == null) return const Scaffold(body: Center(child: Text('No client found')));
    
    final clientEngagements = DummyDataGenerator.engagements.where((e) => e.clientId == client.id).toList();
    final clientFindings = DummyDataGenerator.findings; // In a real app, filter by engagement ID.
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade50,
      appBar: AppBar(
        title: const Text('بوابة العميل (Client Portal)'),
        backgroundColor: const Color(0xFF0F6E56),
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.notifications), onPressed: () {}),
          IconButton(icon: const Icon(Icons.person), onPressed: () {}),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('مرحباً بك في بوابة ${client.nameAr}', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0F6E56))),
              const SizedBox(height: 8),
              const Text('يمكنك هنا متابعة سير العمليات ورفع المستندات المطلوبة والمصادقة على العقود.', style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 32),
              
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Main Content
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        _buildSectionCard(
                          title: 'حالة الارتباطات النشطة',
                          icon: Icons.assignment_turned_in,
                          child: Column(
                            children: clientEngagements.isEmpty ? [const Text('لا توجد ارتباطات نشطة')] : clientEngagements.map((e) {
                              final engTasks = DummyDataGenerator.tasks.where((t) => t.engagementId == e.id).toList();
                              final total = engTasks.length;
                              final done = engTasks.where((t) => t.status == 'Done').length;
                              final progress = total == 0 ? 0.0 : done / total;
                              return Column(
                                children: [
                                  _buildEngagementProgress(e.name, progress),
                                  const Divider(),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildSectionCard(
                          title: 'طلبات المستندات (PBC Requests)',
                          icon: Icons.upload_file,
                          child: Column(
                            children: [
                              _buildPbcRequest('كشف حساب البنك الأهلي - ديسمبر', 'مطلوب رفع المستند', Colors.red),
                              const Divider(),
                              _buildPbcRequest('ميزان المراجعة الافتتاحي', 'تم الرفع', Colors.green),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  // Sidebar
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        _buildSectionCard(
                          title: 'العقود بانتظار التوقيع',
                          icon: Icons.edit_document,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const Text('يوجد عقد استشارات ضريبية بانتظار توقيعك لاعتماده.'),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade700, foregroundColor: Colors.white),
                                onPressed: () {},
                                child: const Text('استعراض وتوقيع'),
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        _buildSectionCard(
                          title: 'الملاحظات ورد الإدارة',
                          icon: Icons.feedback,
                          child: Column(
                            children: [
                              const Text('يرجى الرد على الملاحظات التالية لتضمينها في تقرير المراجعة:', style: TextStyle(color: Colors.grey)),
                              const SizedBox(height: 16),
                              if (clientFindings.isNotEmpty)
                                _buildFindingItem(clientFindings.first.title)
                              else
                                const Text('لا توجد ملاحظات.'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard({required String title, required IconData icon, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF0F6E56)),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0F6E56))),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildEngagementProgress(String title, double progress) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('${(progress * 100).toInt()}%', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.shade200,
            color: const Color(0xFF0F6E56),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          )
        ],
      ),
    );
  }

  Widget _buildPbcRequest(String title, String status, Color color) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
        child: Text(status, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildFindingItem(String title) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.orange.shade50, borderRadius: BorderRadius.circular(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.orange),
        ],
      ),
    );
  }
}
