import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../data/models/document_model.dart';
// Note: We'll create DummyData later or use a dedicated seeder

class DocumentCenterPage extends StatelessWidget {
  const DocumentCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // For demo purposes, we'll generate some dummy data locally or from seeder
    final List<DocumentModel> docs = _getDemoDocuments();
    
    // Group by customer
    final Map<String, List<DocumentModel>> groupedDocs = {};
    for (var doc in docs) {
      final client = doc.clientName ?? 'عام';
      if (!groupedDocs.containsKey(client)) {
        groupedDocs[client] = [];
      }
      groupedDocs[client]!.add(doc);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: 'الرئيسية', route: '/'),
            BreadcrumbItem(label: 'إدارة المستندات (DMS)'),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'أرشيف المستندات',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.upload_file),
              label: const Text('رفع مستند جديد'),
            )
          ],
        ),
        const SizedBox(height: 24),
        Expanded(
          child: ListView.builder(
            itemCount: groupedDocs.keys.length,
            itemBuilder: (context, index) {
              String clientName = groupedDocs.keys.elementAt(index);
              List<DocumentModel> clientDocs = groupedDocs[clientName]!;
              return _buildClientDocumentCard(context, clientName, clientDocs);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildClientDocumentCard(BuildContext context, String clientName, List<DocumentModel> docs) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: true,
          leading: const CircleAvatar(child: Icon(Icons.business)),
          title: Text(clientName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          subtitle: Text('${docs.length} مستندات مؤرشفة'),
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.resolveWith((states) => Colors.grey.shade100),
                columns: const [
                  DataColumn(label: Text('نوع المستند')),
                  DataColumn(label: Text('الرقم')),
                  DataColumn(label: Text('تاريخ الإصدار')),
                  DataColumn(label: Text('تاريخ الانتهاء')),
                  DataColumn(label: Text('الحالة')),
                  DataColumn(label: Text('المرفق')),
                ],
                rows: docs.map((doc) {
                  bool isExpired = doc.expiryDate != null && doc.expiryDate!.isBefore(DateTime.now());
                  return DataRow(cells: [
                    DataCell(Text(doc.name, style: const TextStyle(fontWeight: FontWeight.bold))),
                    DataCell(Text(doc.documentNumber ?? '-')),
                    DataCell(Text(doc.startDate != null ? DateFormat('yyyy-MM-dd').format(doc.startDate!) : '-')),
                    DataCell(Text(
                      doc.expiryDate != null ? DateFormat('yyyy-MM-dd').format(doc.expiryDate!) : '-',
                      style: TextStyle(color: isExpired ? Colors.red : Colors.black, fontWeight: isExpired ? FontWeight.bold : FontWeight.normal),
                    )),
                    DataCell(Chip(
                      label: Text(isExpired ? 'منتهي' : doc.status),
                      backgroundColor: isExpired ? Colors.red.shade50 : Colors.green.shade50,
                      labelStyle: TextStyle(color: isExpired ? Colors.red : Colors.green),
                    )),
                    DataCell(
                      IconButton(
                        icon: const Icon(Icons.picture_as_pdf, color: Colors.redAccent),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('فتح المرفق...')));
                        },
                      ),
                    ),
                  ]);
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  List<DocumentModel> _getDemoDocuments() {
    return [
      DocumentModel(
        id: '1', documentCode: 'DOC-001', name: 'شهادة ضريبة القيمة المضافة (VAT)',
        category: 'Legal', uploaderId: 'u1', uploadDate: DateTime.now(),
        documentNumber: '300123456700003', startDate: DateTime(2022, 1, 1), expiryDate: DateTime(2028, 1, 1),
        status: 'ساري', clientName: 'شركة الرواد للتجارة',
      ),
      DocumentModel(
        id: '2', documentCode: 'DOC-002', name: 'السجل التجاري (CR)',
        category: 'Legal', uploaderId: 'u1', uploadDate: DateTime.now(),
        documentNumber: '1010123456', startDate: DateTime(2023, 5, 10), expiryDate: DateTime(2024, 5, 10), // Expired
        status: 'ساري', clientName: 'شركة الرواد للتجارة',
      ),
      DocumentModel(
        id: '3', documentCode: 'DOC-003', name: 'شهادة مزاولة المهنة',
        category: 'Legal', uploaderId: 'u2', uploadDate: DateTime.now(),
        documentNumber: 'PR-9921', startDate: DateTime(2024, 1, 1), expiryDate: DateTime(2025, 1, 1),
        status: 'ساري', clientName: 'مؤسسة الأفق المحدودة',
      ),
    ];
  }
}
