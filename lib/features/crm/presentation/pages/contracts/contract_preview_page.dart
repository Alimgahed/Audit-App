import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../cubit/client_cubit.dart';
import '../../../data/models/sub_models/client_sub_models.dart';
import 'package:intl/intl.dart' hide TextDirection;

import '../../widgets/contract_document_widget.dart';

class ContractPreviewPage extends StatelessWidget {
  final String clientId;
  final String contractId;

  const ContractPreviewPage({
    super.key,
    required this.clientId,
    required this.contractId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClientCubit, ClientState>(
      builder: (context, state) {
        return state.maybeWhen(
          loaded: (clients) {
            final client = clients.firstWhere((c) => c.id == clientId);
            final contract = client.contracts.firstWhere((c) => c.id == contractId);

            return Directionality(
              textDirection: TextDirection.rtl,
              child: Scaffold(
                appBar: AppBar(
                  title: const Text('معاينة واعتماد العقد'),
                  leading: IconButton(icon: const Icon(Icons.close), onPressed: () => context.go('/client/$clientId')),
                ),
                body: Row(
                  children: [
                    // Contract Document Preview
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(
                        child: ContractDocumentWidget(contract: contract, client: client),
                      ),
                    ),
                    // Actions Panel
                    Expanded(
                      flex: 1,
                      child: Container(
                        color: Colors.blueGrey.shade50,
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Text('إجراءات العقد', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 24),
                            _buildStatusCard(contract.signatureStatus),
                            const SizedBox(height: 32),
                            if (contract.signatureStatus == 'Pending') ...[
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F6E56),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: () {
                                  context.read<ClientCubit>().updateContractSignatureStatus(clientId, contractId, 'InternalSigned');
                                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم توقيع العقد داخلياً بنجاح')));
                                },
                                icon: const Icon(Icons.draw),
                                label: const Text('توقيع إلكتروني للمكتب'),
                              ),
                            ] else if (contract.signatureStatus == 'InternalSigned') ...[
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue.shade700,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: () {
                                  context.read<ClientCubit>().updateContractSignatureStatus(clientId, contractId, 'SentToClient');
                                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم إرسال العقد للعميل للتوقيع')));
                                  // For demo, jump to portal simulation
                                  context.push('/portal/client/$clientId/contract/$contractId/sign');
                                },
                                icon: const Icon(Icons.send),
                                label: const Text('إرسال للعميل للتوقيع'),
                              ),
                            ] else if (contract.signatureStatus == 'SentToClient') ...[
                              OutlinedButton.icon(
                                onPressed: () {
                                  context.push('/portal/client/$clientId/contract/$contractId/sign');
                                },
                                icon: const Icon(Icons.open_in_browser),
                                label: const Text('فتح بوابة العميل (للتجربة)'),
                              )
                            ] else if (contract.signatureStatus == 'BothSigned') ...[
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(color: Colors.green.shade100, borderRadius: BorderRadius.circular(8)),
                                child: const Row(
                                  children: [
                                    Icon(Icons.check_circle, color: Colors.green),
                                    SizedBox(width: 8),
                                    Text('العقد معتمد وموقع من الطرفين', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 24),
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F6E56),
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                ),
                                onPressed: () {
                                  // Simply push to the new Engagement Dashboard with a generated ID 
                                  // (since the Cubit is mocked/seeded, we just route there)
                                  context.push('/engagements/ENG-1/dashboard');
                                },
                                icon: const Icon(Icons.rocket_launch),
                                label: const Text('اعتماد كـ (ارتباط مراجعة) وإنشاء ملف المراجعة'),
                              )
                            ]
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildStatusCard(String status) {
    Color color;
    String text;
    switch (status) {
      case 'InternalSigned':
        color = Colors.blue;
        text = 'موقع من المكتب - بانتظار العميل';
        break;
      case 'SentToClient':
        color = Colors.orange;
        text = 'بانتظار توقيع العميل';
        break;
      case 'BothSigned':
        color = Colors.green;
        text = 'مكتمل وموقع';
        break;
      default:
        color = Colors.grey;
        text = 'مسودة - بانتظار التوقيع الداخلي';
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        border: Border.all(color: color.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text('حالة التوقيع', style: TextStyle(color: color.withValues(alpha: 0.8), fontSize: 12)),
          const SizedBox(height: 8),
          Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
