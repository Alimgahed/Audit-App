import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/widgets/enterprise_data_list.dart';
import '../../../../core/widgets/enterprise_summary_cards.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../data/models/master_data_models.dart';
import '../cubit/master_data_cubit.dart';
import '../cubit/master_data_state.dart';

class SuppliersPage extends StatelessWidget {
  const SuppliersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: 'الرئيسية', route: '/'),
            BreadcrumbItem(label: 'إدارة النظام', route: '/admin'),
            BreadcrumbItem(label: 'الموردين والجهات الخارجية'),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'إدارة الموردين والجهات الخارجية',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: BlocBuilder<MasterDataCubit, MasterDataState>(
            builder: (context, state) {
              return state.maybeWhen(
                loading: () => const Center(child: CircularProgressIndicator()),
                loaded: (suppliers, thirdParties) {
                  return DefaultTabController(
                    length: 2,
                    child: Column(
                      children: [
                        const TabBar(
                          tabs: [
                            Tab(text: 'الموردين والمقاولين (Suppliers)'),
                            Tab(text: 'الجهات الخارجية (Third Parties)'),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: TabBarView(
                            children: [
                              _buildSuppliersTable(context, suppliers),
                              _buildThirdPartiesTable(context, thirdParties),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                orElse: () => const Center(child: Text('حدث خطأ')),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSuppliersTable(BuildContext context, List<SupplierModel> suppliers) {
    final theme = Theme.of(context);
    return Column(
      children: [
        EnterpriseSummaryCards(cards: [
          EnterpriseSummaryCardModel(
            label: 'إجمالي الموردين',
            value: suppliers.length.toString(),
            icon: Icons.storefront,
            iconColor: theme.colorScheme.primary,
            bgColor: theme.colorScheme.primaryContainer.withOpacity(.4),
          ),
        ]),
        const SizedBox(height: 20),
        Expanded(
          child: EnterpriseDataList<SupplierModel>(
            title: 'قائمة الموردين',
            columns: const [
              EnterpriseDataColumn(label: 'الاسم', flex: 3, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'التصنيف', flex: 2, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'جهة الاتصال', flex: 2, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'الهاتف', flex: 2, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'الرصيد المستحق', flex: 2, alignment: Alignment.center),
              EnterpriseDataColumn(label: 'إجراءات', flex: 1, alignment: Alignment.center),
            ],
            data: suppliers,
            onAdd: () {},
            onExport: () {},
            rowBuilder: (sup, isEven) {
              return Container(
                color: isEven ? theme.colorScheme.surface : theme.colorScheme.surfaceVariant.withOpacity(.2),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: Text(sup.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
                    Expanded(flex: 2, child: Text(sup.category, style: theme.textTheme.bodySmall)),
                    Expanded(flex: 2, child: Text(sup.contactPerson, style: theme.textTheme.bodySmall)),
                    Expanded(flex: 2, child: Text(sup.phone, textDirection: TextDirection.ltr, style: theme.textTheme.bodySmall)),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          '${sup.balance.toStringAsFixed(0)} ج.م',
                          style: TextStyle(color: sup.balance > 0 ? Colors.red.shade700 : Colors.green.shade700, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.center,
                        child: IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: () {}),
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
  }

  Widget _buildThirdPartiesTable(BuildContext context, List<ThirdPartyModel> thirdParties) {
    final theme = Theme.of(context);
    return Column(
      children: [
        EnterpriseSummaryCards(cards: [
          EnterpriseSummaryCardModel(
            label: 'إجمالي الجهات الخارجية',
            value: thirdParties.length.toString(),
            icon: Icons.account_balance,
            iconColor: theme.colorScheme.primary,
            bgColor: theme.colorScheme.primaryContainer.withOpacity(.4),
          ),
        ]),
        const SizedBox(height: 20),
        Expanded(
          child: EnterpriseDataList<ThirdPartyModel>(
            title: 'قائمة الجهات الخارجية',
            columns: const [
              EnterpriseDataColumn(label: 'الاسم', flex: 3, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'النوع', flex: 2, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'الوصف', flex: 4, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'إجراءات', flex: 1, alignment: Alignment.center),
            ],
            data: thirdParties,
            onAdd: () {},
            onExport: () {},
            rowBuilder: (tp, isEven) {
              return Container(
                color: isEven ? theme.colorScheme.surface : theme.colorScheme.surfaceVariant.withOpacity(.2),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  children: [
                    Expanded(flex: 3, child: Text(tp.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
                    Expanded(flex: 2, child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(color: theme.colorScheme.primaryContainer.withOpacity(.5), borderRadius: BorderRadius.circular(20)),
                        child: Text(tp.type, style: TextStyle(color: theme.colorScheme.primary, fontSize: 12))
                    )),
                    Expanded(flex: 4, child: Text(tp.description, style: theme.textTheme.bodySmall)),
                    Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.center,
                        child: IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: () {}),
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
  }
}
