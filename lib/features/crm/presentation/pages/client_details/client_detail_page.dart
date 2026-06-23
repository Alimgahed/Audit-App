import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../data/models/client_model.dart';
import '../../cubit/client_cubit.dart';
import '../../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../../../../core/widgets/enterprise_summary_cards.dart';
import '../../../../../core/widgets/enterprise_data_list.dart';
import '../../../data/models/sub_models/client_sub_models.dart';
import 'package:audit_flow/l10n/app_localizations.dart';

class ClientDetailPage extends StatefulWidget {
  final String clientId;
  
  const ClientDetailPage({super.key, required this.clientId});

  @override
  State<ClientDetailPage> createState() => _ClientDetailPageState();
}

class _ClientDetailPageState extends State<ClientDetailPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // 7 tabs for the new PBC feature
    _tabController = TabController(length: 8, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // لوحة ألوان مخصصة ومطابقة لملف الـ HTML
  static const Color kActiveGreenBg = Color(0xFFEAF3DE);
  static const Color kActiveGreenText = Color(0xFF3B6D11);
  static const Color kAvatarGreenBg = Color(0xFFE1F5EE);
  static const Color kAvatarGreenText = Color(0xFF0F6E56);
  static const Color kWarningOrangeText = Color(0xFFBA7517);
  static const Color kBorderColor = Color(0xFFE0E0E0);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocBuilder<ClientCubit, ClientState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (clients) {
            final client = clients.firstWhere(
              (c) => c.id == widget.clientId,
              orElse: () => clients.first,
            );

            return Directionality(
              textDirection: TextDirection.rtl, // لضمان دعم اللغة العربية والاتجاه الصحيح
              child: Scaffold(
                backgroundColor: const Color(0xFFFafaFA),
                body: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. شريط المسار (Breadcrumbs)
                        EnterpriseBreadcrumbs(
                          items: [
                            BreadcrumbItem(label: l10n.home, route: '/'),
                            BreadcrumbItem(label: l10n.crmAndClients, route: '/clients'),
                            BreadcrumbItem(label: client.nameAr),
                          ],
                        ),
                        const SizedBox(height: 18),

                        // 2. الهيدر الرئيسي (Header Card)
                        _buildHeaderCard(context, client),
                        const SizedBox(height: 16),

                        // 3. كروت الإحصائيات الأربعة (Stat Row)
                        _buildStatRow(context, client),
                        const SizedBox(height: 20),

                        // 4. أزرار الأكشن السريعة (Action Bar)
                        _buildActionBar(theme),
                        const SizedBox(height: 20),

                        // 5. شريط التبويبات (Tab Bar)
                        Container(
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                            border: Border(
                              bottom: BorderSide(color: kBorderColor, width: 0.5),
                            ),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            isScrollable: true,
                            labelColor: theme.colorScheme.onSurface,
                            unselectedLabelColor: Colors.grey,
                            indicatorColor: theme.colorScheme.onSurface,
                            indicatorSize: TabBarIndicatorSize.tab,
                            tabs: const [
                              Tab(text: 'الملف الأساسي'),
                              Tab(text: 'جهات التواصل'),
                              Tab(text: 'المالية والبنوك'),
                              Tab(text: 'الخدمات (سير العمل)'),
                              Tab(text: 'العقود'),
                              Tab(text: 'المراجعة والمخاطر'),
                              Tab(text: 'المستندات'),
                              Tab(text: 'طلبات المستندات (PBC)'),
                            ],
                          ),
                        ),

                        // 6. محتوى التبويبات (Tab Content)
                        Expanded(
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                            ),
                            child: TabBarView(
                              controller: _tabController,
                              children: [
                                _buildBasicAndLegalTab(client),
                                _buildContactsAndBranchesTab(client),
                                _buildFinancialAndBankingTab(client),
                                _buildServicesTab(client),
                                _buildContractsTab(client),
                                _buildAuditAndRiskTab(client),
                                _buildDocumentsTab(client),
                                _buildPBCTab(client),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  // الهيدر الرئيسي
  Widget _buildHeaderCard(BuildContext context, ClientModel client) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBorderColor, width: 0.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: const BoxDecoration(
                  color: kAvatarGreenBg,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  client.nameAr.isNotEmpty ? client.nameAr.substring(0, 1) : 'ف',
                  style: const TextStyle(color: kAvatarGreenText, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    client.nameAr,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '${client.clientCode}  ·  تأسست 2008  ·  آخر تحديث: 14 يونيو 2025',
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kBorderColor, width: 0.5),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.business, size: 14, color: Colors.grey),
                    const SizedBox(width: 5),
                    Text(client.industry, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: client.isCurrentClient ? kActiveGreenBg : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(client.isCurrentClient ? Icons.star : Icons.star_border, size: 14, color: client.isCurrentClient ? kActiveGreenText : Colors.grey.shade700),
                    const SizedBox(width: 5),
                    Text(
                      client.isCurrentClient ? 'عميل حالي' : 'عميل سابق',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: client.isCurrentClient ? kActiveGreenText : Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: client.status == 'نشط' ? kActiveGreenBg : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, size: 14, color: client.status == 'نشط' ? kActiveGreenText : Colors.red.shade900),
                    const SizedBox(width: 5),
                    Text(
                      client.status,
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: client.status == 'نشط' ? kActiveGreenText : Colors.red.shade900),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // صف الإحصائيات الأربعة
  Widget _buildStatRow(BuildContext context, ClientModel client) {
    final creditLimit = client.billingSettings?.creditLimit?.toString() ?? '٥٠٠,٠٠٠';
    final theme = Theme.of(context);

    return EnterpriseSummaryCards(
      cards: [
        EnterpriseSummaryCardModel(
          label: 'الحد الائتماني',
          value: creditLimit,
          icon: Icons.account_balance_wallet_outlined,
          iconColor: theme.colorScheme.primary,
          bgColor: theme.colorScheme.primaryContainer.withValues(alpha: 0.4),
        ),
        EnterpriseSummaryCardModel(
          label: 'العقود النشطة',
          value: '${client.contracts.length}',
          icon: Icons.assignment_outlined,
          iconColor: Colors.blue.shade700,
          bgColor: Colors.blue.shade50,
        ),
        EnterpriseSummaryCardModel(
          label: 'الخدمات المقدمة',
          value: '${client.services.length}',
          icon: Icons.design_services_outlined,
          iconColor: Colors.purple.shade700,
          bgColor: Colors.purple.shade50,
        ),
        EnterpriseSummaryCardModel(
          label: 'مستوى المخاطر',
          value: client.calculatedRiskProfile.riskLevel,
          icon: Icons.warning_amber_outlined,
          iconColor: client.calculatedRiskProfile.riskLevel == 'عالي' ? Colors.red.shade700 : Colors.green.shade700,
          bgColor: client.calculatedRiskProfile.riskLevel == 'عالي' ? Colors.red.shade50 : Colors.green.shade50,
        ),
      ],
    );
  }

  // شريط العمليات
  Widget _buildActionBar(ThemeData theme) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.colorScheme.onSurface,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            ),
            onPressed: () {},
            icon: const Icon(Icons.edit, size: 14),
            label: const Text('تعديل البيانات', style: TextStyle(fontSize: 13)),
          ),
          const SizedBox(width: 8),
          _buildActionButton(Icons.filter_frames_outlined, 'إنشاء فاتورة'),
          const SizedBox(width: 8),
          _buildActionButton(Icons.mail, 'إرسال مراسلة'),
          const SizedBox(width: 8),
          _buildActionButton(Icons.download, 'تصدير الملف'),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return OutlinedButton.icon(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black87,
        side: const BorderSide(color: kBorderColor, width: 0.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      onPressed: () {},
      icon: Icon(icon, size: 14),
      label: Text(label, style: const TextStyle(fontSize: 13)),
    );
  }

  // التبويب الأول: مدمج فيه البيانات الأساسية والقانونية
  Widget _buildBasicAndLegalTab(ClientModel client) {
    final info = client.legalInfo;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildSectionTitle('البيانات الأساسية'),
        _buildFieldGrid([
          _buildGridItem('كود العميل', client.clientCode),
          _buildGridItem('الاسم بالعربية', client.nameAr),
          _buildGridItem('الاسم بالإنجليزية', client.nameEn),
          _buildGridItem('نوع العميل', client.clientType),
          _buildGridItem('القطاع', client.industry),
          _buildGridItem('الحالة', client.status),
        ]),
        _buildGridItem('الوصف', client.description ?? 'شركة متخصصة في الاستثمار العقاري وتطوير المشاريع...', fullWidth: true),
        
        const SizedBox(height: 20),
        _buildSectionTitle('البيانات القانونية'),
        if (info != null) ...[
          _buildFieldGrid([
            _buildGridItem('رقم السجل التجاري', info.commercialRegistrationNumber),
            _buildGridItem('تاريخ الإصدار', info.commercialRegistrationIssueDate.toString().split(' ')[0]),
            _buildGridItem('تاريخ الانتهاء', info.commercialRegistrationExpiryDate.toString().split(' ')[0], isWarning: true),
            _buildGridItem('رقم التسجيل الضريبي', info.taxRegistrationNumber),
            _buildGridItem('تاريخ انتهاء الضريبية', info.taxRegistrationExpiryDate?.toString().split(' ')[0] ?? '-', isWarning: true),
            _buildGridItem('رقم ضريبة القيمة المضافة', info.vatRegistrationNumber),
            _buildGridItem('تاريخ انتهاء القيمة المضافة', info.vatRegistrationExpiryDate?.toString().split(' ')[0] ?? '-', isWarning: true),
            _buildGridItem('الشكل القانوني', info.legalForm),
            _buildGridItem('رأس المال المدفوع', '${info.capital ?? "١٠,٠٠٠,٠٠٠"} ر.س'),
            _buildGridItem('بلد التسجيل', 'المملكة العربية السعودية'),
            _buildGridItem('المدينة الرئيسية', 'الرياض'),
          ]),
        ] else
          const Text('لا توجد بيانات قانونية إضافية.'),
      ],
    );
  }

  // التبويب الثاني: جهات التواصل والفروع
  Widget _buildContactsAndBranchesTab(ClientModel client) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildSectionTitle('بيانات الاتصال الرئيسية'),
        _buildFieldGrid([
          _buildGridItem('البريد الإلكتروني', client.mainEmail),
          _buildGridItem('الهاتف الرئيسي', client.mainPhone),
          _buildGridItem('الموقع الإلكتروني', client.website ?? '-'),
        ]),
        const SizedBox(height: 20),
        _buildSectionTitle('جهات الاتصال'),
        ...client.contactPersons.map((cp) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: const BorderSide(color: kBorderColor, width: 0.5)),
          color: const Color(0xFFFafaFA),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFFEEEDFE),
              child: Text(cp.fullName.substring(0, 1), style: const TextStyle(color: Color(0xFF534AB7))),
            ),
            title: Text(cp.fullName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
            subtitle: Text('${cp.position}  ·  ${cp.email}  ·  ${cp.phone ?? ''}', style: const TextStyle(fontSize: 12)),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(icon: const Icon(Icons.phone, size: 18), onPressed: () {}),
                IconButton(icon: const Icon(Icons.mail, size: 18), onPressed: () {}),
              ],
            ),
          ),
        )),
        const SizedBox(height: 20),
        _buildSectionTitle('الفروع'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisExtent: 100, crossAxisSpacing: 10),
          itemCount: client.branches.length,
          itemBuilder: (ctx, i) {
            final b = client.branches[i];
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFafaFA),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kBorderColor, width: 0.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(b.branchName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text('${b.city}، ${b.address}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            );
          },
        )
      ],
    );
  }

  // التبويب الثالث: المالية والبنوك
  Widget _buildFinancialAndBankingTab(ClientModel client) {
    final fp = client.financialProfile;
    final bs = client.billingSettings;
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildSectionTitle('الملف المالي ومستندات الفوترة'),
        _buildFieldGrid([
          _buildGridItem('الإيرادات السنوية', '${fp?.annualRevenue ?? "٣٢م"} ر.س'),
          _buildGridItem('عدد الموظفين', '${fp?.employeeCount ?? "٢٤٠"}'),
          _buildGridItem('نوع الفوترة', bs?.billingType ?? 'شهري'),
          _buildGridItem('شروط الدفع', bs?.paymentTerms ?? 'صافي ٣٠ يوم'),
          _buildGridItem('العملة', bs?.currency ?? 'ر.س (SAR)'),
        ]),
        const SizedBox(height: 20),
        _buildSectionTitle('الحسابات البنكية'),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisExtent: 140, crossAxisSpacing: 10),
          itemCount: client.bankAccounts.length,
          itemBuilder: (ctx, i) {
            final ba = client.bankAccounts[i];
            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFafaFA),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: kBorderColor, width: 0.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(ba.bankName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
                  const Divider(height: 12, color: kBorderColor),
                  Text('رقم الحساب: ${ba.accountNumber}', style: const TextStyle(fontSize: 11)),
                  const SizedBox(height: 4),
                  Text('IBAN: ${ba.iban}', style: const TextStyle(fontSize: 11), overflow: TextOverflow.ellipsis),
                ],
              ),
            );
          },
        )
      ],
    );
  }

  // التبويب الرابع: الخدمات (سير العمل) والعقود
  // التبويب الرابع: الخدمات (سير العمل)
  Widget _buildServicesTab(ClientModel client) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _buildSectionTitle('الخدمات المقدمة (سير العمل)'),
        if (client.services.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 24),
            child: Center(child: Text('لا توجد خدمات مسجلة لهذا العميل.', style: TextStyle(color: Colors.grey))),
          ),
        ...client.services.map((s) {
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: kBorderColor, width: 0.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(s.serviceName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Chip(label: Text(s.status, style: const TextStyle(fontSize: 11))),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text('رقم: ${s.serviceNumber}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    const Spacer(),
                    Text('${s.startDate.toString().split(' ')[0]} - ${s.endDate.toString().split(' ')[0]}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                if (s.attachmentPath != null) ...[
                  const SizedBox(height: 8),
                  InkWell(
                    onTap: () {},
                    child: Row(
                      children: [
                        const Icon(Icons.picture_as_pdf, size: 16, color: Colors.red),
                        const SizedBox(width: 4),
                        const Text('مرفق الخدمة', style: TextStyle(fontSize: 12, color: Colors.blue, decoration: TextDecoration.underline)),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                const Text('تتبع الخطوات:', style: TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 8),
                Stepper(
                  physics: const NeverScrollableScrollPhysics(),
                  margin: EdgeInsets.zero,
                  controlsBuilder: (context, details) => const SizedBox.shrink(),
                  currentStep: s.steps.isEmpty ? 0 : s.steps.indexWhere((step) => step.status != 'مكتمل').clamp(0, s.steps.length - 1),
                  steps: s.steps.map((step) {
                    bool isCompleted = step.status == 'مكتمل';
                    return Step(
                      isActive: isCompleted || step.status == 'جاري العمل',
                      state: isCompleted ? StepState.complete : StepState.indexed,
                      title: Text(step.stepName, style: TextStyle(fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal)),
                      subtitle: Text('المسؤول: ${step.assignedTo} | الحالة: ${step.status}', style: const TextStyle(fontSize: 11)),
                      content: isCompleted && step.completionDate != null
                          ? Text('أُنجزت في: ${step.completionDate!.toString().split(' ')[0]}', style: const TextStyle(fontSize: 11, color: Colors.green))
                          : const SizedBox.shrink(),
                    );
                  }).toList(),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildContractsTab(ClientModel client) {
    if (client.contracts.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 40),
          child: Text('لا توجد عقود مسجلة لهذا العميل.', style: TextStyle(color: Colors.grey, fontSize: 16)),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: SizedBox(
        height: 400, // Fixed height for the data list
        child: EnterpriseDataList(
          title: 'عقود العميل',
          data: client.contracts,
          onAdd: () => context.push('/clients/${client.id}/contracts/new'),
          addLabel: 'إضافة عقد جديد',
          rowBuilder: (c, isEven) {
            final contract = c as ClientContract;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children: [
                  Expanded(flex: 2, child: Text(contract.contractType, style: const TextStyle(fontWeight: FontWeight.bold))),
                  Expanded(flex: 2, child: Text(contract.contractNumber)),
                  Expanded(flex: 2, child: Text('${contract.contractValue} ر.س')),
                  Expanded(flex: 2, child: Text(contract.startDate.toString().split(' ')[0])),
                  Expanded(flex: 2, child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: contract.signatureStatus == 'BothSigned' ? Colors.green.shade50 : Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        contract.signatureStatus == 'BothSigned' ? 'معتمد' : (contract.signatureStatus == 'Draft' ? 'مسودة' : 'بانتظار التوقيع'), 
                        style: TextStyle(
                          fontSize: 12, 
                          color: contract.signatureStatus == 'BothSigned' ? Colors.green.shade700 : Colors.orange.shade800,
                          fontWeight: FontWeight.w500,
                        )
                      ),
                    ),
                  )),
                  Expanded(flex: 3, child: Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton.icon(
                          onPressed: () => context.push('/clients/${client.id}/contracts/${contract.id}/preview'),
                          icon: const Icon(Icons.visibility, size: 16),
                          label: const Text('استعراض'),
                        ),
                      ],
                    )
                  )),
                ],
              ),
            );
          },
          columns: const [
            EnterpriseDataColumn(label: 'نوع العقد', flex: 2, alignment: Alignment.centerRight),
            EnterpriseDataColumn(label: 'رقم العقد', flex: 2, alignment: Alignment.centerRight),
            EnterpriseDataColumn(label: 'القيمة', flex: 2, alignment: Alignment.centerRight),
            EnterpriseDataColumn(label: 'تاريخ البداية', flex: 2, alignment: Alignment.centerRight),
            EnterpriseDataColumn(label: 'الحالة', flex: 2, alignment: Alignment.centerRight),
            EnterpriseDataColumn(label: 'إجراءات', flex: 3, alignment: Alignment.centerRight),
          ],
        ),
      ),
    );
  }

  // التبويب الخامس: المراجعة والمخاطر
  Widget _buildAuditAndRiskTab(ClientModel client) {
    final audit = client.auditInfo;
    final risk = client.calculatedRiskProfile; // الحساب الديناميكي
    final isHighRisk = risk.riskLevel == 'عالي';
    final isMediumRisk = risk.riskLevel == 'متوسط';

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        if (isHighRisk || isMediumRisk)
          Container(
            margin: const EdgeInsets.only(bottom: 20),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isHighRisk ? Colors.red.shade50 : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: isHighRisk ? Colors.red.shade200 : Colors.orange.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.warning_amber_rounded, color: isHighRisk ? Colors.red : Colors.orange),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('تنبيه: العميل يمثل خطر ${risk.riskLevel}', style: TextStyle(fontWeight: FontWeight.bold, color: isHighRisk ? Colors.red.shade900 : Colors.orange.shade900)),
                      Text(risk.complianceNotes ?? '', style: TextStyle(fontSize: 12, color: isHighRisk ? Colors.red.shade800 : Colors.orange.shade800)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        _buildSectionTitle('بيانات المراجعة'),
        if (audit != null)
          _buildFieldGrid([
            _buildGridItem('بداية السنة المالية', audit.fiscalYearStart),
            _buildGridItem('نهاية السنة المالية', audit.fiscalYearEnd),
            _buildGridItem('المراجع الحالي', audit.currentAuditor),
            _buildGridItem('المراجع السابق', audit.previousAuditor ?? '-'),
            _buildGridItem('إطار التقارير المالية', 'IFRS'),
          ]),
        const SizedBox(height: 20),
        _buildSectionTitle('سجل المخاطر (محتسب تلقائياً)'),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFFFafaFA),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: kBorderColor, width: 0.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('المستوى الإجمالي: ${risk.riskLevel}', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: isHighRisk ? 1.0 : (isMediumRisk ? 0.6 : 0.2), 
                backgroundColor: Colors.grey.shade200, 
                color: isHighRisk ? Colors.red : (isMediumRisk ? Colors.orange : Colors.green),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _buildGridItem('ملاحظات الامتثال', risk.complianceNotes ?? '-', fullWidth: true),
      ],
    );
  }

  // التبويب السادس: المستندات والمرفقات
  Widget _buildDocumentsTab(ClientModel client) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topRight,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: kBorderColor, width: 0.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
              ),
              onPressed: () {},
              icon: const Icon(Icons.upload, size: 16),
              label: const Text('رفع مستند جديد', style: TextStyle(fontSize: 13)),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: client.documents.length,
              itemBuilder: (ctx, i) {
                final doc = client.documents[i];
                return Container(
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: kBorderColor, width: 0.5))),
                  child: Row(
                    children: [
                      const Icon(Icons.picture_as_pdf, color: Colors.red, size: 34),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(doc.documentName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                            Text('رقم: ${doc.documentNumber}  ·  ${doc.category}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ),
                      IconButton(icon: const Icon(Icons.download, size: 18), onPressed: () {}),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // التبويب السابع: طلبات المستندات PBC
  Widget _buildPBCTab(ClientModel client) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSectionTitle('طلبات المستندات (PBC)'),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add, size: 16),
                label: const Text('طلب جديد', style: TextStyle(fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: client.pbcRequests.length,
              itemBuilder: (ctx, i) {
                final pbc = client.pbcRequests[i];
                Color statusColor;
                IconData statusIcon;
                switch (pbc.status) {
                  case 'مقبول':
                    statusColor = Colors.green;
                    statusIcon = Icons.check_circle;
                    break;
                  case 'مرفوض':
                    statusColor = Colors.red;
                    statusIcon = Icons.cancel;
                    break;
                  case 'تم الرفع':
                    statusColor = Colors.blue;
                    statusIcon = Icons.cloud_done;
                    break;
                  default:
                    statusColor = Colors.orange;
                    statusIcon = Icons.pending_actions;
                }

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: const BorderSide(color: kBorderColor, width: 0.5)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(statusIcon, color: statusColor, size: 20),
                                const SizedBox(width: 8),
                                Text(pbc.documentName, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                              ],
                            ),
                            Chip(
                              label: Text(pbc.status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold)),
                              backgroundColor: statusColor.withValues(alpha: 0.1),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(pbc.description, style: const TextStyle(fontSize: 12, color: Colors.black87)),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('تاريخ الطلب: ${pbc.requestedDate.toString().split(' ')[0]}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                            if (pbc.status == 'مطلوب')
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF0F0F0),
                                  foregroundColor: Colors.black,
                                  elevation: 0,
                                ),
                                onPressed: () {
                                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم محاكاة رفع المستند من العميل')));
                                },
                                icon: const Icon(Icons.upload, size: 14),
                                label: const Text('محاكاة رفع العميل', style: TextStyle(fontSize: 11)),
                              )
                            else
                              Row(
                                children: [
                                  if (pbc.status == 'تم الرفع') ...[
                                    TextButton(onPressed: () {}, child: const Text('قبول', style: TextStyle(color: Colors.green))),
                                    TextButton(onPressed: () {}, child: const Text('رفض', style: TextStyle(color: Colors.red))),
                                  ],
                                  IconButton(icon: const Icon(Icons.download, size: 18), onPressed: () {}),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // أدوات بناء الواجهة المساعدة لتنظيم التصميم الشبكي (Grid Layout)
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black54)),
          const Divider(height: 8, color: kBorderColor),
        ],
      ),
    );
  }

  Widget _buildFieldGrid(List<Widget> children) {
    return Wrap(
      spacing: 20,
      runSpacing: 10,
      children: children,
    );
  }

  Widget _buildGridItem(String label, String value, {bool fullWidth = false, bool isWarning = false}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double width = fullWidth ? constraints.maxWidth : (constraints.maxWidth - 40) / 3;
        if (width < 120) width = constraints.maxWidth; // لتفادي الـ Overflow على الشاشات الصغيرة
        return Container(
          width: width,
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 11, color: Colors.black38)),
              const SizedBox(height: 3),
              Text(
                value, 
                style: TextStyle(
                  fontSize: 14, 
                  color: isWarning ? kWarningOrangeText : Colors.black87,
                  fontWeight: isWarning ? FontWeight.bold : FontWeight.normal
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}