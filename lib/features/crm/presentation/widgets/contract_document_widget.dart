import 'package:flutter/material.dart';
import 'package:intl/intl.dart' hide TextDirection;
import '../../data/models/sub_models/client_sub_models.dart';
import '../../data/models/client_model.dart';

class ContractDocumentWidget extends StatelessWidget {
  final ClientContract contract;
  final ClientModel client;
  final bool isPreviewMode;

  const ContractDocumentWidget({
    super.key,
    required this.contract,
    required this.client,
    this.isPreviewMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 64),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 10)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Logo Area
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('أوديت فلو للاستشارات والمراجعة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0F6E56))),
                  Text('محاسبون قانونيون واستشاريون', style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
                ],
              ),
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFF0F6E56).withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.account_balance, color: Color(0xFF0F6E56), size: 32),
              ),
            ],
          ),
          const Divider(height: 48, thickness: 2),

          // Title
          const Center(
            child: Text('عقد تقديم خدمات مهنية', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
          ),
          const SizedBox(height: 40),

          // Preamble
          Text('إنه في يوم ${DateFormat('EEEE', 'ar').format(contract.startDate)} الموافق ${DateFormat('yyyy-MM-dd').format(contract.startDate)}م، تم الاتفاق بالتراضي بين كل من:',
            style: const TextStyle(fontSize: 16, height: 1.8),
            textAlign: TextAlign.justify,
          ),
          const SizedBox(height: 24),

          // First Party
          const Text('الطرف الأول:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0F6E56))),
          const SizedBox(height: 8),
          const Text('مؤسسة أوديت فلو للاستشارات والمراجعة، سجل تجاري رقم (١٠١٠١٢٣٤٥٦)، ومقرها الرئيسي في الرياض، المملكة العربية السعودية.', style: TextStyle(fontSize: 16, height: 1.6)),
          const SizedBox(height: 24),

          // Second Party
          const Text('الطرف الثاني:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF0F6E56))),
          const SizedBox(height: 8),
          Text('السادة / ${client.nameAr}، سجل تجاري رقم (${client.legalInfo?.commercialRegistrationNumber ?? "غير متوفر"})، ويمثلهم في التوقيع على هذا العقد السيد / ${contract.secondPartyName}.', style: const TextStyle(fontSize: 16, height: 1.6)),
          const SizedBox(height: 32),

          const Text('التمهيد:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          const Text('حيث أن الطرف الأول مكتب مهني مرخص لتقديم خدمات المراجعة والاستشارات، وحيث أن الطرف الثاني يرغب في الاستعانة بخبرات الطرف الأول، فقد التقت إرادة الطرفين على إبرام هذا العقد وفقاً للبنود التالية:', style: TextStyle(fontSize: 16, height: 1.8), textAlign: TextAlign.justify),
          const SizedBox(height: 32),

          // Clauses (Scope of Work)
          const Text('البند الأول: مجال العمل والخدمات المقدمة', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          ...contract.services.asMap().entries.map((e) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('1-${e.key + 1}. ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(e.value.serviceName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text(e.value.contractBoilerplate.isNotEmpty ? e.value.contractBoilerplate : 'تقديم خدمات ${e.value.serviceName} المتفق عليها.', style: const TextStyle(fontSize: 16, height: 1.6), textAlign: TextAlign.justify),
                    ],
                  ),
                ),
              ],
            ),
          )),
          const SizedBox(height: 16),

          // Fees
          const Text('البند الثاني: الأتعاب المهنية وطريقة السداد', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 16),
          Text('اتفق الطرفان على أن إجمالي قيمة العقد هي (${contract.contractValue} ريال سعودي) شاملة ضريبة القيمة المضافة، موزعة على الخدمات كالتالي:', style: const TextStyle(fontSize: 16, height: 1.8)),
          const SizedBox(height: 16),
          _buildServicesTable(contract.services),
          const SizedBox(height: 32),

          // Standard Clauses
          const Text('البند الثالث: التزامات الطرفين والسرية', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          const Text('يلتزم الطرف الأول بالمحافظة التامة على سرية كافة المعلومات والمستندات التي يحصل عليها من الطرف الثاني. ويلتزم الطرف الثاني بتوفير كافة المستندات والبيانات اللازمة لتمكين الطرف الأول من أداء عمله.', style: TextStyle(fontSize: 16, height: 1.8), textAlign: TextAlign.justify),
          const SizedBox(height: 32),

          const Text('البند الرابع: مدة العقد', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 8),
          Text('يبدأ هذا العقد من تاريخ ${DateFormat('yyyy-MM-dd').format(contract.startDate)} وينتهي في ${DateFormat('yyyy-MM-dd').format(contract.endDate)}، ويُجدد تلقائياً ما لم يخطر أحد الطرفين الآخر برغبته في عدم التجديد.', style: const TextStyle(fontSize: 16, height: 1.8), textAlign: TextAlign.justify),
          const SizedBox(height: 60),

          // Signatures
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildSignatureBlock('الطرف الأول', 'مؤسسة أوديت فلو', contract.signatureStatus == 'InternalSigned' || contract.signatureStatus == 'SentToClient' || contract.signatureStatus == 'BothSigned'),
              _buildSignatureBlock('الطرف الثاني', contract.secondPartyName, contract.signatureStatus == 'BothSigned'),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildServicesTable(List<ContractService> services) {
    return Table(
      border: TableBorder.all(color: Colors.grey.shade400),
      columnWidths: const {
        0: FlexColumnWidth(3),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.grey.shade100),
          children: const [
            Padding(padding: EdgeInsets.all(12), child: Text('الخدمة', style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(12), child: Text('الأجر', style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(12), child: Text('الضريبة', style: TextStyle(fontWeight: FontWeight.bold))),
            Padding(padding: EdgeInsets.all(12), child: Text('الإجمالي', style: TextStyle(fontWeight: FontWeight.bold))),
          ]
        ),
        ...services.map((s) => TableRow(
          children: [
            Padding(padding: const EdgeInsets.all(12), child: Text(s.serviceName)),
            Padding(padding: const EdgeInsets.all(12), child: Text('${s.basePrice}')),
            Padding(padding: const EdgeInsets.all(12), child: Text('${s.taxPercentage}%')),
            Padding(padding: const EdgeInsets.all(12), child: Text('${s.finalTotal}', style: const TextStyle(fontWeight: FontWeight.bold))),
          ]
        )),
      ],
    );
  }

  Widget _buildSignatureBlock(String title, String name, bool isSigned) {
    return Column(
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Text(name, style: TextStyle(color: Colors.grey.shade700)),
        const SizedBox(height: 16),
        Container(
          width: 220,
          height: 120,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
            color: Colors.grey.shade50,
          ),
          alignment: Alignment.center,
          child: isSigned
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('مُعتمد إلكترونياً', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(name, style: TextStyle(color: Colors.blue.shade900, fontFamily: 'Caveat', fontSize: 28, fontStyle: FontStyle.italic)),
                ],
              )
            : const Text('مكان التوقيع', style: TextStyle(color: Colors.grey)),
        )
      ],
    );
  }
}
