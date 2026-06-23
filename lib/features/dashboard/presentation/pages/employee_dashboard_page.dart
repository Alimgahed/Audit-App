import 'package:flutter/material.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../../../core/utils/dummy_data_generator.dart';
import '../../../audit/data/models/engagement_models.dart';

class EmployeeDashboardPage extends StatelessWidget {
  const EmployeeDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EnterpriseBreadcrumbs(
                items: [
                  BreadcrumbItem(label: 'الرئيسية', route: '/'),
                  BreadcrumbItem(label: 'لوحة التحكم الخاصة بي'),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('لوحة تحكم الموظف (My Workspace)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () async {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('جاري توليد البيانات الضخمة (Seeding)...')));
                      await DummyDataGenerator.seedDatabase();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('اكتمل توليد البيانات! قم بتحديث الصفحة.')));
                      }
                    },
                    icon: const Icon(Icons.data_object),
                    label: const Text('توليد البيانات التجريبية (Data Seeder)'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Top Stats
              Row(
                children: [
                  Expanded(child: _buildStatCard('المهام المفتوحة', '12', Icons.task, Colors.blue)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard('أوراق عمل قيد المراجعة', '4', Icons.document_scanner, Colors.orange)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard('الملاحظات المسندة', '2', Icons.warning_amber, Colors.red)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildStatCard('ارتباطاتي', '3', Icons.folder_shared, Colors.green)),
                ],
              ),
              const SizedBox(height: 24),

              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Tasks List
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('مهامي (My Tasks)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const Divider(),
                            Expanded(
                              child: ListView(
                                children: [
                                  _buildTaskRow('مراجعة حسابات البنوك', 'شركة الأفق للتجارة', 'High', 'Pending'),
                                  _buildTaskRow('تحليل أعمار الديون', 'مؤسسة الرياض', 'Medium', 'In Progress'),
                                  _buildTaskRow('استلام مصادقات العملاء', 'مجموعة الرواد', 'High', 'Pending'),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    // Findings List
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('ملاحظاتي (My Findings)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const Divider(),
                            Expanded(
                              child: ListView(
                                children: [
                                  _buildFindingRow('عجز في رصيد النقدية', 'High'),
                                  _buildFindingRow('عدم مطابقة حساب المورد', 'Medium'),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border(left: BorderSide(color: color, width: 4)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          Icon(icon, size: 40, color: color.withValues(alpha: 0.3)),
        ],
      ),
    );
  }

  Widget _buildTaskRow(String title, String client, String priority, String status) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('العميل: $client'),
      trailing: Chip(label: Text(status, style: const TextStyle(fontSize: 11))),
    );
  }

  Widget _buildFindingRow(String title, String severity) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
      subtitle: Text('الخطورة: $severity', style: TextStyle(color: severity == 'High' ? Colors.red : Colors.orange, fontSize: 12)),
      leading: const Icon(Icons.warning, color: Colors.redAccent),
    );
  }
}
