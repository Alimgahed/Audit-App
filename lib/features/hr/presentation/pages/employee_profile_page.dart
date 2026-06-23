import 'package:flutter/material.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../data/models/hr_models.dart';
import 'package:intl/intl.dart';

class EmployeeProfilePage extends StatelessWidget {
  final EmployeeModel employee;

  const EmployeeProfilePage({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EnterpriseBreadcrumbs(
            items: [
              BreadcrumbItem(label: 'الرئيسية', route: '/'),
              BreadcrumbItem(label: 'الموارد البشرية', route: '/hr'),
              BreadcrumbItem(label: employee.fullName),
            ],
          ),
          const SizedBox(height: 24),
          _buildHeaderCard(context),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: _buildSalariesSection(context),
              ),
              const SizedBox(width: 24),
              Expanded(
                flex: 2,
                child: _buildPettyCashSection(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Icon(Icons.person, size: 40, color: Colors.white),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(employee.fullName, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text('${employee.position} | ${employee.department}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.date_range, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('تاريخ الالتحاق: ${DateFormat('yyyy-MM-dd').format(employee.joinDate)}', style: const TextStyle(color: Colors.grey)),
                      const SizedBox(width: 24),
                      Chip(
                        label: Text(employee.status),
                        backgroundColor: employee.status == 'نشط' ? Colors.green.shade50 : Colors.grey.shade100,
                        labelStyle: TextStyle(color: employee.status == 'نشط' ? Colors.green.shade700 : Colors.grey.shade700),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSalariesSection(BuildContext context) {
    double totalSalary = employee.salaries.fold(0, (sum, item) => sum + item.amount);

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('تفاصيل الراتب', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('${totalSalary.toStringAsFixed(0)} ج.م', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.primary)),
              ],
            ),
            const Divider(height: 24),
            if (employee.salaries.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('لا توجد بيانات رواتب حالياً.'),
              ),
            ...employee.salaries.map((salary) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(salary.payrollElement),
                      Text(
                        '${salary.amount > 0 ? "+" : ""}${salary.amount} ج.م',
                        style: TextStyle(
                          color: salary.amount >= 0 ? Colors.green.shade700 : Colors.red.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildPettyCashSection(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('السلف والعهد', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('إضافة عهدة'),
                  style: ElevatedButton.styleFrom(visualDensity: VisualDensity.compact),
                )
              ],
            ),
            const Divider(height: 24),
            if (employee.pettyCash.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('لا توجد سلف أو عهد مسجلة.'),
              ),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: employee.pettyCash.length,
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                final pc = employee.pettyCash[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: pc.status == 'مفتوحة' ? Colors.red.shade50 : Colors.green.shade50,
                    child: Icon(Icons.receipt_long, color: pc.status == 'مفتوحة' ? Colors.red.shade700 : Colors.green.shade700),
                  ),
                  title: Text(pc.description),
                  subtitle: Text('${pc.type} | ${DateFormat('yyyy-MM-dd').format(pc.issueDate)}'),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${pc.amount} ج.م', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(pc.status, style: TextStyle(color: pc.status == 'مفتوحة' ? Colors.red : Colors.green, fontSize: 12)),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
