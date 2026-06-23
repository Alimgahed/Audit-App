import 'package:flutter/material.dart';

class FinalReportGeneratorPage extends StatelessWidget {
  final String engagementId;

  const FinalReportGeneratorPage({super.key, required this.engagementId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(title: const Text('إصدار التقرير النهائي (Final Report)')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'تقرير المحاسب القانوني المستقل',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  const Text(
                    'إلى السادة مساهمي / ملاك شركة ...',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'الرأي',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F6E56),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'لقد راجعنا القوائم المالية المرفقة لشركة ... والتي تشمل المركز المالي كما في 31 ديسمبر، وقائمة الدخل الشامل، وقائمة التغيرات في حقوق الملكية، وقائمة التدفقات النقدية للسنة المنتهية في ذلك التاريخ، وإيضاحات حول القوائم المالية، بما في ذلك ملخص للسياسات المحاسبية الهامة.',
                    style: TextStyle(fontSize: 16, height: 1.8),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'أساس الرأي',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F6E56),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'تمت المراجعة وفقاً لمعايير المراجعة الدولية المعتمدة في المملكة العربية السعودية. ونعتقد أن أدلة المراجعة التي حصلنا عليها كافية ومناسبة لتوفير أساس لإبداء رأينا.',
                    style: TextStyle(fontSize: 16, height: 1.8),
                    textAlign: TextAlign.justify,
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'أهم الملاحظات الجوهرية (Key Audit Matters)',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0F6E56),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Dummy Findings Injected
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      border: Border(
                        right: BorderSide(color: Colors.red.shade400, width: 4),
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '1. تقييم المخزون البطيء الحركة',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'لوحظ وجود مخزون راكد منذ أكثر من سنتين بقيمة 500,000 ريال دون تكوين مخصص هبوط أسعار بضاعة.',
                        ),
                        SizedBox(height: 8),
                        Text(
                          'رد الإدارة: جاري دراسة وضع المخزون وتكوين المخصص اللازم خلال الربع القادم.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      border: Border(
                        right: BorderSide(
                          color: Colors.orange.shade400,
                          width: 4,
                        ),
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '2. مصادقات البنوك المفتوحة',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'يوجد فرق في تسوية أحد البنوك بمبلغ 25,000 ريال غير مبرر.',
                        ),
                        SizedBox(height: 8),
                        Text(
                          'رد الإدارة: تم اكتشاف الخطأ وتعديل القيد المعلق.',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 60),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Column(
                        children: [
                          Text(
                            'مؤسسة أوديت فلو للاستشارات والمراجعة',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 16),
                          Text(
                            '...................................................',
                          ),
                          SizedBox(height: 8),
                          Text(
                            'علي مجاهد - محاسب قانوني ترخيص (1234)',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.picture_as_pdf),
                  label: const Text('تصدير PDF'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0F6E56),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.edit),
                  label: const Text('تحرير المسودة'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
