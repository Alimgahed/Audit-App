import 'package:flutter/material.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import 'package:go_router/go_router.dart';

class EngagementDashboardPage extends StatelessWidget {
  final String engagementId;

  const EngagementDashboardPage({super.key, required this.engagementId});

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
                  BreadcrumbItem(label: 'الارتباطات', route: '/engagements'),
                  BreadcrumbItem(
                    label: 'ارتباط المراجعة الخارجية - شركة الأفق',
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'لوحة تحكم الارتباط (Engagement Dashboard)',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F6E56),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () =>
                        context.push('/engagements/$engagementId/workspace'),
                    icon: const Icon(Icons.folder_open),
                    label: const Text('فتح ملف المراجعة (Workspace)'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Engagement Progress
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'نسبة الإنجاز الكلية',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '65%',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0F6E56),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: 0.65,
                      backgroundColor: Colors.grey.shade200,
                      color: const Color(0xFF0F6E56),
                      minHeight: 12,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Key Metrics
              Row(
                children: [
                  Expanded(
                    child: _buildMetricCard(
                      'المهام المكتملة',
                      '45 / 70',
                      Icons.check_circle,
                      Colors.green,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCard(
                      'المهام المتأخرة',
                      '5',
                      Icons.timer_off,
                      Colors.red,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCard(
                      'مخاطر عالية',
                      '2',
                      Icons.warning,
                      Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMetricCard(
                      'الملاحظات المفتوحة',
                      '8',
                      Icons.flag,
                      Colors.blue,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Bottom Section
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Team
                    Expanded(
                      flex: 1,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'فريق العمل',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Divider(),
                            _buildTeamMember('أحمد محمد', 'Manager'),
                            _buildTeamMember('سارة علي', 'Senior Auditor'),
                            _buildTeamMember('خالد سعيد', 'Junior Auditor'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    // Recent Activity
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'أحدث النشاطات',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Divider(),
                            _buildActivityRow(
                              'تم الانتهاء من مراجعة البنوك',
                              'سارة علي',
                              'قبل ساعتين',
                            ),
                            _buildActivityRow(
                              'إضافة ملاحظة: عجز المخزون',
                              'خالد سعيد',
                              'قبل 5 ساعات',
                            ),
                            _buildActivityRow(
                              'تم استلام مصادقة العميل',
                              'أحمد محمد',
                              'أمس',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color),
              Text(
                value,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildTeamMember(String name, String role) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundColor: Colors.blueGrey.shade100,
        child: const Icon(Icons.person, color: Colors.blueGrey),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(role),
    );
  }

  Widget _buildActivityRow(String action, String by, String time) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.history, color: Colors.grey),
      title: Text(action),
      subtitle: Text('بواسطة: $by'),
      trailing: Text(
        time,
        style: const TextStyle(color: Colors.grey, fontSize: 12),
      ),
    );
  }
}
