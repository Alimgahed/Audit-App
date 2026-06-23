import 'package:flutter/material.dart';
import '../../../../core/widgets/enterprise_data_list.dart';
import '../../../../core/models/master_data_item.dart';

class MasterDataPage extends StatelessWidget {
  const MasterDataPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MasterDataItem> dummyData = [
      MasterDataItem(id: '1', code: 'DEP-01', nameEn: 'Audit & Assurance', nameAr: 'المراجعة والتأكيد'),
      MasterDataItem(id: '2', code: 'DEP-02', nameEn: 'Tax Advisory', nameAr: 'الاستشارات الضريبية'),
      MasterDataItem(id: '3', code: 'DEP-03', nameEn: 'Consulting', nameAr: 'الاستشارات'),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'البيانات الأساسية (إعدادات النظام)',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 24),
        Expanded(
          child: EnterpriseDataList<MasterDataItem>(
            title: 'الأقسام الإدارية (Departments)',
            columns: const [
              EnterpriseDataColumn(label: 'الرمز', flex: 2, alignment: Alignment.centerLeft),
              EnterpriseDataColumn(label: 'الاسم (English)', flex: 3, alignment: Alignment.centerLeft),
              EnterpriseDataColumn(label: 'الاسم (عربي)', flex: 3, alignment: Alignment.centerRight),
              EnterpriseDataColumn(label: 'الحالة', flex: 2, alignment: Alignment.center),
              EnterpriseDataColumn(label: 'إجراءات', flex: 2, alignment: Alignment.center),
            ],
            data: dummyData,
            onAdd: () {},
            onExport: () {},
            rowBuilder: (item, isEven) {
              final theme = Theme.of(context);
              return Container(
                color: isEven ? theme.colorScheme.surface : theme.colorScheme.surfaceVariant.withOpacity(.2),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Row(
                  children: [
                    Expanded(flex: 2, child: Align(alignment: Alignment.centerLeft, child: Text(item.code, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)))),
                    Expanded(flex: 3, child: Align(alignment: Alignment.centerLeft, child: Text(item.nameEn, style: theme.textTheme.bodySmall))),
                    Expanded(flex: 3, child: Align(alignment: Alignment.centerRight, child: Text(item.nameAr, style: theme.textTheme.bodySmall))),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.center,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: item.isActive ? Colors.green.shade50 : Colors.red.shade50,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(item.isActive ? 'نشط' : 'غير نشط', style: TextStyle(color: item.isActive ? Colors.green.shade700 : Colors.red.shade700, fontSize: 12)),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(icon: const Icon(Icons.edit, size: 20), onPressed: () {}),
                            IconButton(icon: const Icon(Icons.delete, size: 20, color: Colors.red), onPressed: () {}),
                          ],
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
  }
}
