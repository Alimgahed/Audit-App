import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../cubit/client_cubit.dart';
import '../../widgets/contract_document_widget.dart';

class ClientPortalSimulationPage extends StatelessWidget {
  final String clientId;
  final String contractId;

  const ClientPortalSimulationPage({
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
                backgroundColor: Colors.grey.shade100,
                appBar: AppBar(
                  backgroundColor: const Color(0xFF1E293B),
                  foregroundColor: Colors.white,
                  title: const Text('بوابة العملاء - توقيع مستند'),
                  leading: IconButton(icon: const Icon(Icons.exit_to_app), onPressed: () => context.pop()),
                ),
                body: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(
                        child: ContractDocumentWidget(contract: contract, client: client),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Center(
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
                          padding: const EdgeInsets.all(32),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 20)],
                          ),
                          child: contract.signatureStatus == 'BothSigned'
                            ? _buildSuccessScreen(context)
                            : _buildSigningScreen(context, client.nameAr, contract.contractValue.toString(), contract.secondPartyName),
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

  Widget _buildSigningScreen(BuildContext context, String clientName, String amount, String secondPartyName) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.description_outlined, size: 64, color: Color(0xFF0F6E56)),
        const SizedBox(height: 24),
        const Text(
          'طلب توقيع عقد',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        Text(
          'أهلاً بك ممثل شركة $clientName،\nقامت مؤسسة أوديت فلو بإرسال عقد "تقديم خدمات مهنية" لك لمراجعته وتوقيعه إلكترونياً.',
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: Colors.blueGrey.shade50, borderRadius: BorderRadius.circular(8)),
          child: Column(
            children: [
              _infoRow('المرسل:', 'مؤسسة أوديت فلو'),
              const Divider(),
              _infoRow('المستند:', 'عقد تقديم خدمات مهنية'),
              const Divider(),
              _infoRow('إجمالي القيمة:', '$amount ر.س'),
            ],
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'بالضغط على زر الموافقة والتوقيع، أنت تقر كممثل مفوض (السيد/ $secondPartyName) بموافقتك على بنود العقد كاملة.',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0F6E56),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            context.read<ClientCubit>().updateContractSignatureStatus(clientId, contractId, 'BothSigned');
          },
          child: const Text('أوافق وأوقع إلكترونياً', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: () {},
          child: const Text('تحميل نسخة للعرّض (PDF)'),
        )
      ],
    );
  }

  Widget _buildSuccessScreen(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.check_circle_outline, size: 80, color: Colors.green),
        const SizedBox(height: 24),
        const Text(
          'تم توقيع العقد بنجاح',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 16),
        const Text(
          'تم اعتماد العقد من الطرفين. تم إرسال نسخة إلكترونية إلى بريدك الإلكتروني.',
          style: TextStyle(fontSize: 16),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 32),
        ElevatedButton(
          onPressed: () => context.pop(),
          child: const Text('العودة للنظام (Demo)'),
        )
      ],
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}
