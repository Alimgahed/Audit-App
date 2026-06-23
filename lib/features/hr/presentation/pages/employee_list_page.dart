import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audit_flow/l10n/app_localizations.dart';
import '../../../../core/widgets/enterprise_data_list.dart';
import '../../../../core/widgets/enterprise_summary_cards.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../data/models/hr_models.dart';
import '../cubit/hr_cubit.dart';
import '../cubit/hr_state.dart';
import 'employee_profile_page.dart';

class EmployeeListPage extends StatelessWidget {
  const EmployeeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: l10n.home, route: '/'),
            BreadcrumbItem(label: l10n.hrAndPayroll),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.hrAndPayroll,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('قريباً: إضافة موظف جديد')));
              },
              icon: const Icon(Icons.add),
              label: const Text('إضافة موظف'),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Expanded(
          child: BlocBuilder<HrCubit, HrState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (employees) {
                  final theme = Theme.of(context);
                  return Column(
                    children: [
                      EnterpriseSummaryCards(cards: [
                        EnterpriseSummaryCardModel(
                          label: 'إجمالي الموظفين',
                          value: employees.length.toString(),
                          icon: Icons.people_outline,
                          iconColor: theme.colorScheme.primary,
                          bgColor: theme.colorScheme.primaryContainer.withOpacity(.4),
                        ),
                        EnterpriseSummaryCardModel(
                          label: 'نشط',
                          value: employees.where((e) => e.status == 'نشط').length.toString(),
                          icon: Icons.check_circle_outline,
                          iconColor: Colors.green.shade700,
                          bgColor: Colors.green.shade50,
                        ),
                        EnterpriseSummaryCardModel(
                          label: 'العهد المفتوحة',
                          value: employees.where((e) => e.totalOpenPettyCash > 0).length.toString(),
                          icon: Icons.account_balance_wallet_outlined,
                          iconColor: Colors.red.shade700,
                          bgColor: Colors.red.shade50,
                        ),
                      ]),
                      const SizedBox(height: 20),
                      Expanded(
                        child: EnterpriseDataList<EmployeeModel>(
                          title: 'سجل الموظفين والعهد',
                          columns: const [
                            EnterpriseDataColumn(label: 'الاسم', flex: 3, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'القسم', flex: 2, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'المسمى الوظيفي', flex: 2, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'الراتب الأساسي', flex: 2, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'العهد المفتوحة', flex: 2, alignment: Alignment.center),
                            EnterpriseDataColumn(label: 'الحالة', flex: 2, alignment: Alignment.center),
                            EnterpriseDataColumn(label: 'إجراءات', flex: 2, alignment: Alignment.center),
                          ],
                          data: employees,
                          onAdd: () {
                            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('قريباً: إضافة موظف جديد')));
                          },
                          onExport: () {},
                          rowBuilder: (emp, isEven) {
                            final hasPettyCash = emp.totalOpenPettyCash > 0;
                            return Container(
                              color: isEven ? theme.colorScheme.surface : theme.colorScheme.surfaceVariant.withOpacity(.2),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                              child: Row(
                                children: [
                                  Expanded(flex: 3, child: Text(emp.fullName, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
                                  Expanded(flex: 2, child: Text(emp.department, style: theme.textTheme.bodySmall)),
                                  Expanded(flex: 2, child: Text(emp.position, style: theme.textTheme.bodySmall)),
                                  Expanded(flex: 2, child: Text('${emp.baseSalary.toStringAsFixed(0)} ج.م', style: theme.textTheme.bodySmall)),
                                  Expanded(
                                    flex: 2,
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: hasPettyCash 
                                          ? Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                              decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(6)),
                                              child: Text('${emp.totalOpenPettyCash} ج.م', style: TextStyle(color: Colors.red.shade700, fontSize: 12)),
                                            )
                                          : const Text('-', style: TextStyle(color: Colors.grey)),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: emp.status == 'نشط' ? Colors.green.shade50 : Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(emp.status, style: TextStyle(color: emp.status == 'نشط' ? Colors.green.shade700 : Colors.grey.shade700, fontSize: 12)),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    flex: 2,
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: TextButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => EmployeeProfilePage(employee: emp),
                                            ),
                                          );
                                        },
                                        child: const Text('الملف الشخصي'),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
                orElse: () => const Center(child: Text('حدث خطأ أثناء جلب البيانات')),
              );
            },
          ),
        ),
      ],
    );
  }
}
