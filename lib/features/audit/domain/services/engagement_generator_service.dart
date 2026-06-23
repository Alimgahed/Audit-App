import '../../data/models/engagement_models.dart';
import '../../../crm/data/models/sub_models/client_sub_models.dart';

class EngagementGeneratorService {
  static EngagementModel createEngagementFromContract(
    ClientContract contract,
    String clientId,
    List<EngagementTeamMember> teamMembers,
  ) {
    return EngagementModel(
      id: 'ENG-${DateTime.now().millisecondsSinceEpoch}',
      clientId: clientId,
      contractId: contract.id,
      name: 'ارتباط ${contract.contractType}',
      status: 'Active',
      startDate: contract.startDate,
      endDate: contract.endDate,
      teamMembers: teamMembers,
    );
  }

  static AuditFileModel generateAuditFile(
    String engagementId,
    List<AuditSection> sections,
  ) {
    // Generate sections based on service type.
    if (sections.isEmpty) {
      sections = [
      const AuditSection(
        id: 'S1',
        title: 'التخطيط وتقييم المخاطر (Planning)',
        programs: [
          AuditProgram(
            id: 'P1',
            title: 'فهم بيئة العميل',
            procedures: ['الحصول على الهيكل التنظيمي', 'فهم دورة الإيرادات'],
          ),
        ],
      ),
      const AuditSection(
        id: 'S2',
        title: 'النقدية وما في حكمها (Cash)',
        programs: [
          AuditProgram(
            id: 'P2',
            title: 'مراجعة البنوك',
            procedures: [
              'مطابقة كشوف الحسابات البنكية',
              'إرسال مصادقات للبنوك',
            ],
          ),
        ],
      ),
      const AuditSection(
        id: 'S3',
        title: 'العملاء وأوراق القبض (Receivables)',
        programs: [],
      ),
      const AuditSection(id: 'S4', title: 'المخزون (Inventory)', programs: []),
      const AuditSection(
        id: 'S5',
        title: 'الأصول الثابتة (Fixed Assets)',
        programs: [],
      ),
      const AuditSection(
        id: 'S6',
        title: 'الموردين وأوراق الدفع (Payables)',
        programs: [],
      ),
      const AuditSection(
        id: 'S7',
        title: 'الرواتب والأجور (Payroll)',
        programs: [],
      ),
      const AuditSection(id: 'S8', title: 'الإيرادات (Revenue)', programs: []),
      const AuditSection(id: 'S9', title: 'المصروفات (Expenses)', programs: []),
      ];
    }

    return AuditFileModel(
      id: 'AF-$engagementId',
      engagementId: engagementId,
      sections: sections,
    );
  }

  static List<AuditTaskModel> generateInitialTasks(String engagementId) {
    return [
      _createTask(
        engagementId,
        'طلب مستندات العميل (PBC)',
        'إرسال قائمة طلبات مبدئية للعميل',
      ),
      _createTask(
        engagementId,
        'مراجعة ميزان المراجعة',
        'مطابقة الميزان الافتتاحي والحركات',
      ),
      _createTask(engagementId, 'جرد المخزون', 'حضور جرد المخزون الفعلي'),
      _createTask(
        engagementId,
        'مراجعة البنوك',
        'طلب ومراجعة التسويات البنكية',
      ),
      _createTask(
        engagementId,
        'مراجعة العملاء',
        'تحليل أعمار الديون والمصادقات',
      ),
      _createTask(
        engagementId,
        'مراجعة الموردين',
        'مراجعة أرصدة الموردين وحركات الدفع',
      ),
      _createTask(
        engagementId,
        'مراجعة الرواتب',
        'مراجعة كشوف الرواتب ومطابقتها مع التأمينات',
      ),
      _createTask(
        engagementId,
        'تحضير الملاحظات',
        'تجميع كافة الملاحظات وإعداد مسودة التقرير',
      ),
      _createTask(
        engagementId,
        'إعداد التقرير النهائي',
        'كتابة تقرير المحاسب القانوني النهائي',
      ),
    ];
  }

  static AuditTaskModel _createTask(
    String engagementId,
    String title,
    String desc,
  ) {
    return AuditTaskModel(
      id: 'TSK-${DateTime.now().microsecondsSinceEpoch}',
      engagementId: engagementId,
      title: title,
      description: desc,
      priority: 'High',
      plannedStart: DateTime.now(),
      plannedEnd: DateTime.now().add(const Duration(days: 7)),
      status: 'Pending',
      progress: 0.0,
      assignedTo: '',
      assignedBy: 'System',
      requiredRole: _getRoleForTitle(title),
      estimatedHours: 8.0,
      category: 'General',
      dueDays: 5,
    );
  }

  static String _getRoleForTitle(String title) {
    if (title.contains('النهائي')) return 'Manager';
    if (title.contains('مراجعة ميزان') || title.contains('تحضير')) return 'Senior Auditor';
    if (title.contains('مستندات') || title.contains('البنوك') || title.contains('الرواتب')) return 'Assistant Auditor';
    return 'Auditor';
  }
}
