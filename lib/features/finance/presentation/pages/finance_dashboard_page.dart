import 'package:flutter/material.dart';

import 'package:audit_flow/l10n/app_localizations.dart';
import '../../../../core/widgets/enterprise_data_table.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../data/models/invoice_model.dart';
import '../../data/models/expense_model.dart';

class FinanceDashboardPage extends StatefulWidget {
  const FinanceDashboardPage({super.key});

  @override
  State<FinanceDashboardPage> createState() => _FinanceDashboardPageState();
}

class _FinanceDashboardPageState extends State<FinanceDashboardPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    // Demo data for now
    final List<InvoiceModel> dummyInvoices = _getDemoInvoices();
    final List<ExpenseModel> dummyExpenses = _getDemoExpenses();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: l10n.home, route: '/'),
            BreadcrumbItem(label: 'الإدارة المالية'), // Finance
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'الإدارة المالية',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        TabBar(
          controller: _tabController,
          labelColor: Theme.of(context).colorScheme.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Theme.of(context).colorScheme.primary,
          tabs: const [
            Tab(text: 'فواتير ومطالبات العملاء', icon: Icon(Icons.receipt)),
            Tab(text: 'المصروفات', icon: Icon(Icons.money_off)),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // Invoices Tab
              EnterpriseDataTable<InvoiceModel>(
                title: 'فواتير العملاء',
                columns: const ['رقم الفاتورة', 'العميل', 'النوع', 'سعر البيع', 'مصروفات محملة', 'الإجمالي', 'الحالة', 'إجراءات'],
                data: dummyInvoices,
                onAdd: () {},
                onExport: () {},
                rowBuilder: (invoice) {
                  return [
                    DataCell(Text(invoice.invoiceNo)),
                    DataCell(Text(invoice.clientName ?? invoice.clientId)),
                    DataCell(Text(invoice.type)),
                    DataCell(Text('${invoice.sellingPrice.toStringAsFixed(0)} ج.م')),
                    DataCell(Text('${invoice.expenses.toStringAsFixed(0)} ج.م')),
                    DataCell(Text('${invoice.totalAmount.toStringAsFixed(0)} ج.م', style: const TextStyle(fontWeight: FontWeight.bold))),
                    DataCell(Chip(
                      label: Text(invoice.status),
                      backgroundColor: invoice.status == 'Paid' ? Colors.green.shade50 : Colors.red.shade50,
                      labelStyle: TextStyle(color: invoice.status == 'Paid' ? Colors.green : Colors.red),
                    )),
                    DataCell(
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('عرض'),
                      ),
                    ),
                  ];
                },
              ),
              
              // Expenses Tab
              EnterpriseDataTable<ExpenseModel>(
                title: 'سجل المصروفات',
                columns: const ['التاريخ', 'النوع', 'البيان', 'العميل المرتبط', 'المبلغ', 'الحالة', 'مرفقات'],
                data: dummyExpenses,
                onAdd: () {},
                onExport: () {},
                rowBuilder: (expense) {
                  return [
                    DataCell(Text(expense.date.toString().substring(0, 10))),
                    DataCell(Text(expense.type)),
                    DataCell(Text(expense.description)),
                    DataCell(Text(expense.clientName ?? '-')),
                    DataCell(Text('${expense.amount.toStringAsFixed(0)} ج.م', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red))),
                    DataCell(Text(expense.status)),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.receipt_long, color: Colors.blue),
                        onPressed: () {},
                      ),
                    ),
                  ];
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  List<InvoiceModel> _getDemoInvoices() {
    return [
      InvoiceModel(
        id: '1', invoiceNo: 'INV-2023-001', clientId: 'c1', clientName: 'شركة الرواد للتجارة',
        engagementId: 'e1', type: 'Monthly Agreement', sellingPrice: 5000, expenses: 0,
        amount: 5000, vatAmount: 750, totalAmount: 5750, issueDate: DateTime.now(), dueDate: DateTime.now().add(const Duration(days: 30)),
        status: 'Unpaid',
      ),
      InvoiceModel(
        id: '2', invoiceNo: 'INV-2023-002', clientId: 'c2', clientName: 'مؤسسة الأفق المحدودة',
        engagementId: 'e2', type: 'مطالبة', sellingPrice: 15000, expenses: 2000,
        amount: 17000, vatAmount: 2550, totalAmount: 19550, issueDate: DateTime.now(), dueDate: DateTime.now().add(const Duration(days: 15)),
        status: 'Paid',
      ),
    ];
  }

  List<ExpenseModel> _getDemoExpenses() {
    return [
      ExpenseModel(
        id: '1', type: 'Office Operation', category: 'Supplies', description: 'أدوات مكتبية', amount: 1500, date: DateTime.now(),
        isRecoverable: false, status: 'Approved',
      ),
      ExpenseModel(
        id: '2', type: 'Customers', category: 'Travel', description: 'تذاكر طيران لزيارة العميل', amount: 3500, date: DateTime.now(),
        clientId: 'c1', clientName: 'شركة الرواد للتجارة', isRecoverable: true, status: 'Reimbursed',
      ),
    ];
  }
}
