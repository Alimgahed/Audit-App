import 'dart:math';
import '../../../features/crm/data/models/client_model.dart';
import '../../../features/crm/data/models/sub_models/client_sub_models.dart';

class ClientSeeder {
  static final _random = Random(42); // Fixed seed for consistent dummy data

  static final _industries = [
    'مقاولات وبناء', 'تصنيع وإنتاج', 'رعاية صحية', 
    'تعليم', 'تكنولوجيا معلومات', 'تجارة تجزئة', 
    'خدمات لوجستية', 'قطاع حكومي'
  ];

  static final _cities = ['القاهرة', 'الجيزة', 'الإسكندرية', 'المنصورة', 'أسيوط', 'شرم الشيخ'];
  
  static final _companyNames = [
    'الأمل', 'النور', 'المستقبل', 'الرواد', 'السلام', 'الحديثة', 'المتحدة', 'الشرق', 'النيل', 'العربية'
  ];

  static final _firstNames = ['أحمد', 'محمد', 'محمود', 'مصطفى', 'إبراهيم', 'علي', 'عمر', 'خالد', 'حسن', 'طارق'];
  static final _lastNames = ['السيد', 'عبدالله', 'حسن', 'فهمي', 'كامل', 'توفيق', 'ياسين', 'عثمان', 'رضا', 'فاروق'];

  static List<ClientModel> generate(int count) {
    return List.generate(count, (index) => _generateClient(index));
  }

  static ClientModel _generateClient(int index) {
    final industry = _industries[_random.nextInt(_industries.length)];
    final city = _cities[_random.nextInt(_cities.length)];
    final companyName = "${_companyNames[_random.nextInt(_companyNames.length)]} ${industry.split(' ')[0]}";
    final isFormerClient = _random.nextDouble() > 0.8;
    
    final id = "CLI-${(index + 1).toString().padLeft(3, '0')}";

    final isHighRisk = _random.nextDouble() > 0.8;
    final isMediumRisk = _random.nextDouble() > 0.6 && !isHighRisk;
    
    DateTime taxExpiry;
    if (isHighRisk) {
      taxExpiry = DateTime.now().subtract(const Duration(days: 10)); // Expired
    } else if (isMediumRisk) {
      taxExpiry = DateTime.now().add(const Duration(days: 15)); // Expiring soon
    } else {
      taxExpiry = DateTime.now().add(const Duration(days: 365)); // Valid
    }

    final legalInfo = ClientLegalInfo(
      commercialRegistrationNumber: 'CR-${10000 + index}',
      commercialRegistrationIssueDate: DateTime(2010, 1, 1),
      commercialRegistrationExpiryDate: taxExpiry.add(const Duration(days: 60)),
      taxRegistrationNumber: 'TAX-${20000 + index}',
      taxRegistrationExpiryDate: taxExpiry,
      vatRegistrationNumber: 'VAT-${30000 + index}',
      vatRegistrationExpiryDate: taxExpiry.add(const Duration(days: 30)),
      legalForm: ['ذ.م.م', 'مساهمة مقفلة', 'تضامن'][_random.nextInt(3)],
      capital: (_random.nextInt(50) + 1) * 1000000.0,
      establishmentDate: DateTime(2010, 1, 1),
    );

    return ClientModel(
      id: id,
      clientCode: id,
      nameAr: companyName,
      nameEn: 'Company ${index + 1} Ltd.',
      clientType: _random.nextBool() ? 'شركة مساهمة' : 'ذات مسئولية محدودة',
      industry: industry,
      status: _random.nextDouble() > 0.1 ? 'نشط' : 'موقوف',
      mainEmail: 'info@company${index + 1}.com.eg',
      mainPhone: '+2010${_random.nextInt(9000000) + 1000000}',
      website: 'www.company${index + 1}.com.eg',
      description: 'واحدة من الشركات الرائدة في قطاع $industry في مصر.',
      
      legalInfo: legalInfo,

      contactPersons: List.generate(_random.nextInt(3) + 1, (cIdx) {
        return ClientContactPerson(
          id: '$id-C$cIdx',
          fullName: '${_firstNames[_random.nextInt(_firstNames.length)]} ${_lastNames[_random.nextInt(_lastNames.length)]}',
          position: cIdx == 0 ? 'المدير المالي (CFO)' : 'مدير الحسابات',
          email: 'finance$cIdx@company${index + 1}.com.eg',
          phone: '+2011${_random.nextInt(9000000) + 1000000}',
        );
      }),

      branches: [
        ClientBranch(
          id: '$id-B1',
          branchName: 'المركز الرئيسي',
          country: 'مصر',
          city: city,
          address: 'شارع التسعين، التجمع الخامس',
        ),
      ],

      bankAccounts: [
        ClientBankAccount(
          id: '$id-BA1',
          bankName: 'البنك الأهلي المصري',
          branchName: 'فرع التجمع',
          accountNumber: '100${_random.nextInt(90000000)}',
          iban: 'EG${_random.nextInt(90) + 10}000000000000000000000',
          swiftCode: 'NBEGEGCX',
          currency: 'EGP',
        ),
      ],

      auditInfo: ClientAuditInfo(
        fiscalYearStart: '01-01',
        fiscalYearEnd: '12-31',
        currentAuditor: 'Audit Flow Partners',
        previousAuditor: 'KPMG',
        lastAuditDate: DateTime(2023, 12, 31),
        riskLevel: ['عالي', 'متوسط', 'منخفض'][_random.nextInt(3)],
      ),

      services: [
        ClientService(
          id: '$id-S1',
          serviceNumber: 'SRV-2024-${index+1}A',
          serviceName: 'المراجعة الخارجية',
          status: 'جاري العمل',
          startDate: DateTime.now().subtract(const Duration(days: 30)),
          endDate: DateTime.now().add(const Duration(days: 60)),
          attachmentPath: 'assets/demo_documents/service_agreement_01.pdf',
          steps: [
            ServiceStep(id: '$id-S1-1', stepName: 'قبول الارتباط', assignedTo: 'أحمد (مراجع أول)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 10))),
            ServiceStep(id: '$id-S1-2', stepName: 'التخطيط', assignedTo: 'أحمد (مراجع أول)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 5))),
            ServiceStep(id: '$id-S1-3', stepName: 'طلب المستندات (PBC)', assignedTo: 'محمود (مراجع)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 2))),
            ServiceStep(id: '$id-S1-4', stepName: 'الفحص الجوهري', assignedTo: 'محمود (مراجع)', status: 'جاري العمل'),
            ServiceStep(id: '$id-S1-5', stepName: 'مراجعة الشريك', assignedTo: 'علي (شريك)', status: 'قيد الانتظار'),
            ServiceStep(id: '$id-S1-6', stepName: 'إصدار التقرير', assignedTo: 'علي (شريك)', status: 'قيد الانتظار'),
          ],
        ),
        if (_random.nextBool()) ClientService(
          id: '$id-S2', 
          serviceNumber: 'SRV-2024-${index+1}B',
          serviceName: 'تأسيس شركة', 
          status: 'مكتمل',
          startDate: DateTime.now().subtract(const Duration(days: 60)),
          endDate: DateTime.now().subtract(const Duration(days: 10)),
          attachmentPath: 'assets/demo_documents/incorporation_contract.pdf',
          steps: [
            ServiceStep(id: '$id-S2-1', stepName: 'عدم التباس الاسم', assignedTo: 'سيد (محامي)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 40))),
            ServiceStep(id: '$id-S2-2', stepName: 'توثيق العقد', assignedTo: 'سيد (محامي)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 35))),
            ServiceStep(id: '$id-S2-3', stepName: 'السجل التجاري', assignedTo: 'سيد (محامي)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 30))),
            ServiceStep(id: '$id-S2-4', stepName: 'البطاقة الضريبية', assignedTo: 'سيد (محامي)', status: 'مكتمل', completionDate: DateTime.now().subtract(const Duration(days: 25))),
          ],
        ),
      ],

      pbcRequests: [
        PBCRequestModel(
          id: '$id-PBC1',
          documentName: 'ميزان المراجعة (Trial Balance)',
          description: 'برجاء رفع ميزان المراجعة الختامي بصيغة Excel',
          status: 'مقبول',
          requestedDate: DateTime.now().subtract(const Duration(days: 15)),
          uploadedDate: DateTime.now().subtract(const Duration(days: 12)),
          attachmentPath: 'assets/demo_documents/trial_balance.xlsx',
        ),
        PBCRequestModel(
          id: '$id-PBC2',
          documentName: 'كشوف حسابات البنوك',
          description: 'كشوف الحسابات للربع الأخير مختومة',
          status: 'تم الرفع',
          requestedDate: DateTime.now().subtract(const Duration(days: 15)),
          uploadedDate: DateTime.now().subtract(const Duration(days: 2)),
          attachmentPath: 'assets/demo_documents/financial_statements_2024.pdf',
        ),
        PBCRequestModel(
          id: '$id-PBC3',
          documentName: 'عينة فواتير المشتريات',
          description: 'أكبر 50 فاتورة مشتريات خلال العام',
          status: 'مطلوب',
          requestedDate: DateTime.now().subtract(const Duration(days: 5)),
        ),
      ],

      contracts: [
        ClientContract(
          id: '$id-CTR1',
          contractNumber: 'CTR-2024-${index+1}',
          contractType: 'مراجعة سنوية',
          secondPartyName: 'ممثل الشركة',
          startDate: DateTime(2023, 1, 1),
          endDate: isFormerClient ? DateTime(2023, 12, 31) : DateTime.now().add(const Duration(days: 365)),
          financialPeriodEnd: DateTime(2023, 12, 31),
          subtotal: 100000.0,
          totalDiscount: 0.0,
          totalTax: 15000.0,
          contractValue: (_random.nextInt(500) + 50) * 1000.0,
          status: isFormerClient ? 'منتهي' : 'ساري',
          signatureStatus: 'BothSigned',
        )
      ],

      billingSettings: const ClientBillingSettings(
        billingType: 'أتعاب مقطوعة (Fixed Fee)',
        paymentTerms: '30 يوم',
        creditLimit: 500000.0,
        currency: 'EGP',
      ),

      financialProfile: ClientFinancialProfile(
        annualRevenue: (_random.nextInt(90) + 10) * 1000000.0,
        employeeCount: _random.nextInt(500) + 50,
        numberOfBranches: _random.nextInt(10) + 1,
        companySize: 'شركة كبرى',
      ),

      riskProfile: ClientRiskProfile(
        riskLevel: ['عالي', 'متوسط', 'منخفض'][_random.nextInt(3)],
        riskFactors: ['تغيرات في الإدارة', 'مخاطر سيولة'],
        complianceNotes: 'ملتزم بتقديم الإقرارات',
      ),

      documents: [
        ClientDocument(
          id: '$id-DOC1',
          documentNumber: 'CR-${index+1}',
          documentName: 'السجل التجاري',
          category: 'Commercial Registration',
          issueDate: DateTime(2020, 1, 1),
          version: '1.0',
          status: 'معتمد',
          attachmentPath: 'assets/demo_documents/commercial_registration_01.pdf',
        ),
        ClientDocument(
          id: '$id-DOC2',
          documentNumber: 'TAX-${index+1}',
          documentName: 'البطاقة الضريبية',
          category: 'Tax Card',
          issueDate: DateTime(2020, 1, 1),
          version: '1.0',
          status: 'معتمد',
          attachmentPath: 'assets/demo_documents/tax_card_01.pdf',
        ),
      ],
    );
  }
}
