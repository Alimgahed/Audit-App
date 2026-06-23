import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/enterprise_data_table.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../data/models/purchasing_models.dart';

class PurchasingDashboardPage extends StatefulWidget {
  const PurchasingDashboardPage({super.key});

  @override
  State<PurchasingDashboardPage> createState() => _PurchasingDashboardPageState();
}

class _PurchasingDashboardPageState extends State<PurchasingDashboardPage> with SingleTickerProviderStateMixin {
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
    final List<AssetItemModel> dummyAssets = _getDemoAssets();
    final List<SupplierMasterModel> dummySuppliers = _getDemoSuppliers();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: 'الرئيسية', route: '/'),
            BreadcrumbItem(label: 'المشتريات (Purchasing)'),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'المشتريات والأصول',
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
            Tab(text: 'سجل الأصول (Laptops, Furniture)', icon: Icon(Icons.computer)),
            Tab(text: 'البيانات الرئيسية للموردين', icon: Icon(Icons.store)),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              // Assets Tab
              EnterpriseDataTable<AssetItemModel>(
                title: 'الأصول والمشتريات',
                columns: const ['النوع', 'الوصف', 'المورد', 'التكلفة', 'تاريخ الشراء', 'العهدة (Assigned To)', 'الحالة', 'إجراءات'],
                data: dummyAssets,
                onAdd: () {},
                onExport: () {},
                rowBuilder: (asset) {
                  return [
                    DataCell(Text(asset.type, style: const TextStyle(fontWeight: FontWeight.bold))),
                    DataCell(Text(asset.description)),
                    DataCell(Text(asset.supplierName)),
                    DataCell(Text('${asset.cost.toStringAsFixed(0)} ج.م')),
                    DataCell(Text(DateFormat('yyyy-MM-dd').format(asset.purchaseDate))),
                    DataCell(Text(asset.assignedTo)),
                    DataCell(Chip(
                      label: Text(asset.status),
                      backgroundColor: asset.status == 'In Use' ? Colors.green.shade50 : Colors.grey.shade100,
                      labelStyle: TextStyle(color: asset.status == 'In Use' ? Colors.green : Colors.grey),
                    )),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {},
                      ),
                    ),
                  ];
                },
              ),
              
              // Suppliers Tab
              EnterpriseDataTable<SupplierMasterModel>(
                title: 'قائمة الموردين',
                columns: const ['اسم المورد', 'الفئة', 'مسؤول التواصل', 'الهاتف', 'البريد الإلكتروني', 'الحالة', 'إجراءات'],
                data: dummySuppliers,
                onAdd: () {},
                onExport: () {},
                rowBuilder: (supplier) {
                  return [
                    DataCell(Text(supplier.name, style: const TextStyle(fontWeight: FontWeight.bold))),
                    DataCell(Text(supplier.category)),
                    DataCell(Text(supplier.contactPerson)),
                    DataCell(Text(supplier.phone)),
                    DataCell(Text(supplier.email)),
                    DataCell(Chip(
                      label: Text(supplier.status),
                      backgroundColor: supplier.status == 'Active' ? Colors.green.shade50 : Colors.red.shade50,
                      labelStyle: TextStyle(color: supplier.status == 'Active' ? Colors.green : Colors.red),
                    )),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.info_outline, color: Colors.blue),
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

  List<AssetItemModel> _getDemoAssets() {
    return [
      AssetItemModel(
        id: '1', type: 'Laptop', description: 'MacBook Pro M2', supplierId: 's1', supplierName: 'TechStore Egypt',
        cost: 65000, purchaseDate: DateTime(2023, 10, 1), assignedTo: 'علي مجاهد', status: 'In Use',
      ),
      AssetItemModel(
        id: '2', type: 'Furniture', description: 'مكتب مدير (Ergonomic Desk)', supplierId: 's2', supplierName: 'Smart Furniture Co.',
        cost: 12000, purchaseDate: DateTime(2024, 1, 15), assignedTo: 'الإدارة', status: 'In Use',
      ),
    ];
  }

  List<SupplierMasterModel> _getDemoSuppliers() {
    return [
      const SupplierMasterModel(
        id: 's1', name: 'TechStore Egypt', category: 'IT', contactPerson: 'محمد سعيد',
        phone: '01012345678', email: 'sales@techstore.eg', status: 'Active',
      ),
      const SupplierMasterModel(
        id: 's2', name: 'Smart Furniture Co.', category: 'Furniture', contactPerson: 'أحمد محمود',
        phone: '01123456789', email: 'info@smartfurniture.com', status: 'Active',
      ),
    ];
  }
}
