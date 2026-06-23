import 'package:flutter/material.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EnterpriseBreadcrumbs(
                items: [
                  BreadcrumbItem(label: 'الرئيسية', route: '/'),
                  BreadcrumbItem(label: 'لوحة القيادة (Admin Dashboard)'),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('نظرة عامة على أداء المكتب', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0F6E56), foregroundColor: Colors.white),
                    onPressed: () {},
                    icon: const Icon(Icons.download),
                    label: const Text('تصدير التقرير الشهري'),
                  )
                ],
              ),
              const SizedBox(height: 24),
              
              // First Row: Firm Overview & KPIs
              Row(
                children: [
                  Expanded(child: _buildKpiCard('إجمالي الإيرادات (YTD)', '4,200,000 ر.س', Icons.account_balance_wallet, Colors.teal)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildKpiCard('الربحية (Profitability)', '24%', Icons.trending_up, Colors.green)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildKpiCard('مؤشر صحة التدقيق', '88%', Icons.health_and_safety, Colors.indigo)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildKpiCard('مؤشر تعاون العملاء', '78%', Icons.handshake, Colors.amber)),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildKpiCard('الارتباطات الحالية', '42', Icons.assignment, Colors.blue)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildKpiCard('مهام متأخرة', '34', Icons.warning, Colors.red)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildKpiCard('موظفين بعبء زائد', '3', Icons.people_alt, Colors.orange)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildKpiCard('مخاطر حرجة (Critical)', '12', Icons.radar, Colors.redAccent)),
                ],
              ),
              const SizedBox(height: 24),

              // Charts and Lists
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // System Alerts & Intelligence
                  Expanded(
                    flex: 1,
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('تنبيهات الذكاء الاصطناعي (AI Alerts)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              const Divider(),
                              _buildAlertRow('العملاء الأكثر خطورة: TechCorp Global', Colors.red),
                              _buildAlertRow('العملاء الأكثر خطورة: BuildIt Construction', Colors.orange),
                              _buildAlertRow('يوجد 3 موظفين يتجاوز عبء العمل لديهم 100%', Colors.orange),
                              _buildAlertRow('انخفاض مؤشر تعاون العملاء بنسبة 5% هذا الشهر', Colors.amber),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('اعتمادات معلقة (Pending Approvals)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              const Divider(),
                              _buildAlertRow('التقرير النهائي: HealthPlus', Colors.orange),
                              _buildAlertRow('رأي المراجعة: FinHub Bank', Colors.red),
                              _buildAlertRow('إغلاق ورقة عمل: Retail Giant', Colors.blue),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  // Progress Overview
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('حالة الارتباطات النشطة (Engagements Progress)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Divider(),
                          _buildProgressRow('المراجعة الخارجية - شركة الأفق', 0.8),
                          const SizedBox(height: 16),
                          _buildProgressRow('الاستشارات الضريبية - مؤسسة الرياض', 0.45),
                          const SizedBox(height: 16),
                          _buildProgressRow('التدقيق الداخلي - مستشفى الشفاء', 0.15),
                          const SizedBox(height: 16),
                          _buildProgressRow('تأسيس كيان قانوني - مصنع البلاستيك', 0.95),
                        ],
                      ),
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

  Widget _buildKpiCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey), overflow: TextOverflow.ellipsis),
                const SizedBox(height: 8),
                Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 28),
          )
        ],
      ),
    );
  }

  Widget _buildAlertRow(String msg, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(Icons.circle, size: 10, color: color),
          const SizedBox(width: 12),
          Expanded(child: Text(msg, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildProgressRow(String title, double progress) {
    return Column(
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
          color: progress > 0.8 ? Colors.green : (progress > 0.4 ? Colors.blue : Colors.orange),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        )
      ],
    );
  }
}
