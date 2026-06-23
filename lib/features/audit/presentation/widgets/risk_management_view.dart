import 'package:flutter/material.dart';
import '../../data/models/risk_model.dart';

class RiskManagementView extends StatefulWidget {
  final List<RiskModel> risks;
  final Function(RiskModel) onAddRisk;

  const RiskManagementView({
    super.key,
    required this.risks,
    required this.onAddRisk,
  });

  @override
  State<RiskManagementView> createState() => _RiskManagementViewState();
}

class _RiskManagementViewState extends State<RiskManagementView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'إدارة المخاطر (Risk Management)',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF0F6E56),
                ),
              ),
              ElevatedButton.icon(
                onPressed: _showAddRiskDialog,
                icon: const Icon(Icons.add),
                label: const Text('إضافة خطر جديد'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F6E56),
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _buildRiskList(widget.risks),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskList(List<RiskModel> risks) {
    if (risks.isEmpty) {
      return const Center(
        child: Text(
          'لا توجد مخاطر مسجلة حتى الآن',
          style: TextStyle(color: Colors.grey, fontSize: 18),
        ),
      );
    }
    return ListView.builder(
      itemCount: risks.length,
      itemBuilder: (context, index) {
        final risk = risks[index];
        final isSystem = risk.source == 'system';
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            side: BorderSide(color: isSystem ? Colors.red.shade200 : Colors.orange.shade200),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ListTile(
            leading: Icon(
              isSystem ? Icons.warning_amber_rounded : Icons.report_problem,
              color: isSystem ? Colors.red : Colors.orange,
              size: 32,
            ),
            title: Text(risk.title, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(risk.description),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Chip(label: Text('المستوى: ${risk.likelihood}'), backgroundColor: Colors.grey.shade100),
                    const SizedBox(width: 8),
                    Chip(label: Text('التصنيف: ${risk.category}'), backgroundColor: Colors.grey.shade100),
                  ],
                ),
              ],
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }

  void _showAddRiskDialog() {
    // Simple mock dialog for now
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('إضافة خطر جديد'),
          content: const Text('سيتم إضافة نموذج المخاطر هنا... (محاكاة ديمو)'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                final newRisk = RiskModel(
                  id: 'man_${DateTime.now().millisecondsSinceEpoch}',
                  engagementId: 'ENG',
                  title: 'خطر اكتشفه المراجع',
                  category: 'مراجعة حسابات',
                  likelihood: 'متوسط',
                  impact: 'متوسط',
                  description: 'ملاحظة تم تدوينها أثناء عملية الفحص الميداني',
                  mitigationPlan: 'يجب زيادة حجم العينة',
                  source: 'manual',
                  identifiedAt: DateTime.now(),
                );
                widget.onAddRisk(newRisk);
                Navigator.pop(context);
              },
              child: const Text('حفظ'),
            ),
          ],
        );
      },
    );
  }
}
