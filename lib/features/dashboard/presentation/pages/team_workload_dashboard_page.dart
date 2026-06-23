import 'package:flutter/material.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';

// Temporary model to hold dashboard data
class EmployeeWorkloadSummary {
  final String id;
  final String name;
  final String role;
  final int openTasks;
  final int completedTasks;
  final int overdueTasks;
  final double utilization;

  EmployeeWorkloadSummary({
    required this.id,
    required this.name,
    required this.role,
    required this.openTasks,
    required this.completedTasks,
    required this.overdueTasks,
    required this.utilization,
  });
}

class TeamWorkloadDashboardPage extends StatelessWidget {
  const TeamWorkloadDashboardPage({super.key});

  List<EmployeeWorkloadSummary> _getDummyData() {
    return [
      EmployeeWorkloadSummary(id: 'EMP-1', name: 'Mohamed', role: 'Manager', openTasks: 3, completedTasks: 120, overdueTasks: 0, utilization: 0.85),
      EmployeeWorkloadSummary(id: 'EMP-2', name: 'Ahmed', role: 'Senior Auditor', openTasks: 5, completedTasks: 85, overdueTasks: 1, utilization: 0.90),
      EmployeeWorkloadSummary(id: 'EMP-3', name: 'Ali', role: 'Auditor', openTasks: 8, completedTasks: 45, overdueTasks: 1, utilization: 0.95),
      EmployeeWorkloadSummary(id: 'EMP-4', name: 'Mahmoud', role: 'Auditor', openTasks: 7, completedTasks: 40, overdueTasks: 0, utilization: 0.80),
      EmployeeWorkloadSummary(id: 'EMP-5', name: 'Mostafa', role: 'Auditor', openTasks: 8, completedTasks: 43, overdueTasks: 2, utilization: 0.92),
      EmployeeWorkloadSummary(id: 'EMP-6', name: 'Omar', role: 'Auditor', openTasks: 7, completedTasks: 39, overdueTasks: 0, utilization: 0.78),
      EmployeeWorkloadSummary(id: 'EMP-7', name: 'Youssef', role: 'Assistant Auditor', openTasks: 12, completedTasks: 20, overdueTasks: 3, utilization: 1.0),
      EmployeeWorkloadSummary(id: 'EMP-8', name: 'Karim', role: 'Assistant Auditor', openTasks: 10, completedTasks: 18, overdueTasks: 0, utilization: 0.85),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final team = _getDummyData();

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
                  BreadcrumbItem(label: 'إدارة الفريق', route: '/team'),
                  BreadcrumbItem(label: 'حجم العمل والتوزيع (Team Workload)'),
                ],
              ),
              const SizedBox(height: 24),
              const Text('لوحة حجم عمل الفريق (Team Workload Dashboard)', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('يتم استخدام هذه البيانات بواسطة محرك التوزيع الذكي (Smart Assignment Engine) لضمان توزيع المهام بشكل عادل.', style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 0.9,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: team.length,
                  itemBuilder: (context, index) {
                    return _buildEmployeeCard(team[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmployeeCard(EmployeeWorkloadSummary emp) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0F6E56).withValues(alpha: 0.05),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                CircleAvatar(backgroundColor: const Color(0xFF0F6E56).withValues(alpha: 0.2), child: Text(emp.name.substring(0, 1), style: const TextStyle(color: Color(0xFF0F6E56), fontWeight: FontWeight.bold))),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(emp.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(emp.role, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                )
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildStatRow('مهام مفتوحة (Open)', emp.openTasks.toString(), Colors.blue),
                const SizedBox(height: 12),
                _buildStatRow('منجزة (Completed)', emp.completedTasks.toString(), Colors.green),
                const SizedBox(height: 12),
                _buildStatRow('متأخرة (Overdue)', emp.overdueTasks.toString(), emp.overdueTasks > 0 ? Colors.red : Colors.grey),
                const SizedBox(height: 24),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('نسبة الإشغال', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        Text('${(emp.utilization * 100).toInt()}%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: emp.utilization >= 1.0 ? Colors.red : const Color(0xFF0F6E56))),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: emp.utilization,
                      backgroundColor: Colors.grey.shade200,
                      color: emp.utilization >= 1.0 ? Colors.red : const Color(0xFF0F6E56),
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(3),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: valueColor.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
          child: Text(value, style: TextStyle(fontWeight: FontWeight.bold, color: valueColor, fontSize: 13)),
        )
      ],
    );
  }
}
