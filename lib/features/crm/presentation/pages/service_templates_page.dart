import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/service_catalog_cubit.dart';
import '../cubit/service_catalog_state.dart';
import '../../../../../core/widgets/enterprise_breadcrumbs.dart';
import 'package:audit_flow/l10n/app_localizations.dart';

class ServiceTemplatesPage extends StatelessWidget {
  const ServiceTemplatesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFFafaFA),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EnterpriseBreadcrumbs(
                  items: [
                    BreadcrumbItem(label: l10n.home, route: '/'),
                    BreadcrumbItem(label: 'دليل الخدمات'),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('دليل خدمات الشركة', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0F6E56),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      onPressed: () {
                        // TODO: Show Add Template Dialog
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('قريباً: إضافة خدمة جديدة')));
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('إضافة خدمة جديدة'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: BlocBuilder<ServiceCatalogCubit, ServiceCatalogState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: () => const Center(child: CircularProgressIndicator()),
                        loaded: (templates) {
                          if (templates.isEmpty) {
                            return const Center(child: Text('لا توجد خدمات مضافة حتى الآن.'));
                          }
                          return ListView.builder(
                            itemCount: templates.length,
                            itemBuilder: (context, index) {
                              final template = templates[index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 16),
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  side: const BorderSide(color: Color(0xFFE0E0E0)),
                                ),
                                child: ExpansionTile(
                                  title: Text(template.serviceName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  subtitle: Text(template.category, style: const TextStyle(color: Colors.grey)),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(template.description, style: const TextStyle(color: Colors.black87)),
                                          const SizedBox(height: 16),
                                          const Text('خطوات العمل القياسية:', style: TextStyle(fontWeight: FontWeight.bold)),
                                          const SizedBox(height: 8),
                                          ...template.defaultSteps.map((step) => ListTile(
                                            contentPadding: EdgeInsets.zero,
                                            leading: CircleAvatar(
                                              radius: 12,
                                              backgroundColor: const Color(0xFFE1F5EE),
                                              child: const Icon(Icons.check, size: 12, color: Color(0xFF0F6E56)),
                                            ),
                                            title: Text(step.stepName, style: const TextStyle(fontSize: 14)),
                                            subtitle: Text('المدة التقديرية: ${step.estimatedDurationDays} أيام | المسؤول: ${step.defaultAssignedRole}', style: const TextStyle(fontSize: 12)),
                                          )),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        orElse: () => const Center(child: Text('حدث خطأ')),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
