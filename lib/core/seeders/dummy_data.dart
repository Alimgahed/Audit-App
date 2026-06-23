import '../../features/finance/data/models/invoice_model.dart';
import '../../features/dms/data/models/document_model.dart';

class DummyData {

  static final List<InvoiceModel> invoices = [
    InvoiceModel(
      id: '1',
      invoiceNo: 'INV-2024-001',
      clientId: 'CLI-001',
      engagementId: 'ENG-2024-001',
      amount: 150000,
      vatAmount: 21000,
      totalAmount: 171000,
      issueDate: DateTime.now().subtract(const Duration(days: 10)),
      dueDate: DateTime.now().add(const Duration(days: 20)),
      status: 'Sent',
      type: 'Monthly Agreement',
      sellingPrice: 150000,
      expenses: 0,
    ),
  ];

  static final List<DocumentModel> documents = [
    DocumentModel(
      id: '1',
      documentCode: 'DOC-2024-001',
      name: 'TechCorp Trial Balance Q1',
      category: 'Financial Statement',
      uploaderId: 'EMP-001',
      uploadDate: DateTime.now().subtract(const Duration(days: 2)),
      status: 'Approved',
      clientId: '1',
      versions: [
        DocumentVersionModel(
          id: 'v1',
          versionNumber: '1.0',
          fileUrl: 'https://storage/doc1.pdf',
          uploadedById: 'EMP-001',
          timestamp: DateTime.now().subtract(const Duration(days: 2)),
        )
      ],
    ),
  ];
}
