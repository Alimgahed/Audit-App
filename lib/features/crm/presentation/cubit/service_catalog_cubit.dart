import 'package:flutter_bloc/flutter_bloc.dart';
import 'service_catalog_state.dart';
import '../../data/models/service_template_model.dart';

class ServiceCatalogCubit extends Cubit<ServiceCatalogState> {
  ServiceCatalogCubit() : super(const ServiceCatalogState.initial());

  List<ServiceTemplateModel> _templates = [];

  void loadTemplates() {
    emit(const ServiceCatalogState.loading());
    
    // Simulate loading data
    Future.delayed(const Duration(milliseconds: 500), () {
      _templates = [
        ServiceTemplateModel(
          id: 'svc_audit_001',
          serviceName: 'المراجعة الخارجية السنوية',
          description: 'مراجعة القوائم المالية السنوية وإصدار تقرير المحاسب القانوني المستقل.',
          category: 'Audit',
          contractBoilerplate: 'القيام بأعمال المراجعة للقوائم المالية للطرف الثاني وفقاً لمعايير المراجعة الدولية المعتمدة في المملكة العربية السعودية، وإبداء الرأي المهني المستقل حول مدى عدالة القوائم المالية ومركزها المالي، وإصدار تقرير المحاسب القانوني المستقل.',
          defaultSteps: [
            const ServiceStepTemplate(id: 's1', stepName: 'التخطيط وفهم بيئة العمل', estimatedDurationDays: 10, defaultAssignedRole: 'Manager'),
            const ServiceStepTemplate(id: 's2', stepName: 'العمل الميداني واختبارات الرقابة', estimatedDurationDays: 40, defaultAssignedRole: 'Senior'),
            const ServiceStepTemplate(id: 's3', stepName: 'إصدار مسودة التقرير', estimatedDurationDays: 8, defaultAssignedRole: 'Partner'),
          ],
        ),
        ServiceTemplateModel(
          id: 'svc_tax_001',
          serviceName: 'الإقرارات الضريبية والزكوية',
          description: 'إعداد وتقديم إقرارات ضريبة القيمة المضافة والزكاة والدخل.',
          category: 'Tax',
          contractBoilerplate: 'التزام الطرف الأول بإعداد ومراجعة الإقرارات الضريبية (ضريبة القيمة المضافة / ضريبة الاستقطاع / الزكاة) وفقاً للأنظمة المعمول بها في هيئة الزكاة والضريبة والجمارك، وتمثيل الطرف الثاني أمام الهيئة ومتابعة خطابات الربط وتقديم الاعتراضات اللازمة في المواعيد النظامية.',
          defaultSteps: [
            const ServiceStepTemplate(id: 't1', stepName: 'جمع البيانات والفواتير', estimatedDurationDays: 15, defaultAssignedRole: 'Junior'),
            const ServiceStepTemplate(id: 't2', stepName: 'إعداد الإقرار الضريبي', estimatedDurationDays: 10, defaultAssignedRole: 'Senior'),
            const ServiceStepTemplate(id: 't3', stepName: 'المراجعة والاعتماد', estimatedDurationDays: 5, defaultAssignedRole: 'Manager'),
          ],
        ),
        ServiceTemplateModel(
          id: 'svc_adv_001',
          serviceName: 'تأسيس شركات',
          description: 'إصدار السجل التجاري والبطاقة الضريبية والتراخيص.',
          category: 'Advisory',
          contractBoilerplate: 'القيام بكافة الإجراءات القانونية والإدارية اللازمة لتأسيس الكيان القانوني للطرف الثاني، واستخراج السجل التجاري والبطاقة الضريبية، وتوثيق عقد التأسيس لدى الجهات المختصة، وفتح ملفات العمل والتأمينات الاجتماعية.',
          defaultSteps: [
            const ServiceStepTemplate(id: 'a1', stepName: 'حجز الاسم التجاري وإعداد العقد', estimatedDurationDays: 8, defaultAssignedRole: 'Legal'),
            const ServiceStepTemplate(id: 'a2', stepName: 'التوثيق وإصدار السجل', estimatedDurationDays: 12, defaultAssignedRole: 'Legal'),
          ],
        ),
      ];
      emit(ServiceCatalogState.loaded(_templates));
    });
  }

  void addTemplate(ServiceTemplateModel template) {
    _templates = List.from(_templates)..add(template);
    emit(ServiceCatalogState.loaded(_templates));
  }
}
