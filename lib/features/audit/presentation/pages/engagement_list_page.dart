import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:audit_flow/l10n/app_localizations.dart';
import '../../../../core/widgets/enterprise_data_list.dart';
import '../../../../core/widgets/enterprise_summary_cards.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../../../core/widgets/loading_shimmer.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../data/models/engagement_models.dart';
import '../cubit/engagement_cubit.dart';

class EngagementListPage extends StatelessWidget {
  const EngagementListPage({super.key});

  void _showAddEngagementDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final titleController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(l10n.addNew),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'نوع المراجعة (Audit Type)',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () {
                  final newEng = EngagementModel(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    clientId: 'client_1',
                    name: titleController.text,
                    status: 'Active',
                    startDate: DateTime.now(),
                    endDate: DateTime.now().add(const Duration(days: 30)),
                    teamMembers: [],
                  );
                context.read<EngagementCubit>().addEngagement(newEng);
                Navigator.pop(ctx);
              },
              child: const Text('حفظ'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: l10n.home, route: '/'),
            BreadcrumbItem(label: l10n.engagements),
          ],
        ),
        const SizedBox(height: 16),
        const SizedBox(height: 16),
        Expanded(
          child: BlocBuilder<EngagementCubit, EngagementState>(
            builder: (context, state) {
              return state.when(
                initial: () => const SizedBox(),
                loading: () => const EnterpriseLoadingShimmer(height: 400),
                error: (msg) => Center(child: Text('خطأ: \$msg')),
                loaded: (engagements) {
                  if (engagements.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.assignment,
                      title: 'لا يوجد مهام مراجعة',
                      description: 'قم بإضافة ارتباط جديد للبدء',
                      actionLabel: l10n.addNew,
                      onActionPressed: () => _showAddEngagementDialog(context),
                    );
                  }
                  final theme = Theme.of(context);
                  return Column(
                    children: [
                      EnterpriseSummaryCards(cards: [
                        EnterpriseSummaryCardModel(
                          label: 'إجمالي المهام',
                          value: engagements.length.toString(),
                          icon: Icons.assignment,
                          iconColor: theme.colorScheme.primary,
                          bgColor: theme.colorScheme.primaryContainer.withOpacity(.4),
                        ),
                        EnterpriseSummaryCardModel(
                          label: 'نشطة',
                          value: engagements.where((e) => e.status == 'Active').length.toString(),
                          icon: Icons.play_circle_outline,
                          iconColor: Colors.blue.shade700,
                          bgColor: Colors.blue.shade50,
                        ),
                        EnterpriseSummaryCardModel(
                          label: 'مكتملة',
                          value: engagements.where((e) => e.status == 'Completed').length.toString(),
                          icon: Icons.check_circle_outline,
                          iconColor: Colors.green.shade700,
                          bgColor: Colors.green.shade50,
                        ),
                      ]),
                      const SizedBox(height: 20),
                      Expanded(
                        child: EnterpriseDataList<EngagementModel>(
                          title: l10n.engagements,
                          columns: const [
                            EnterpriseDataColumn(label: 'Name', flex: 3, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'Client ID', flex: 2, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'Status', flex: 2, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'Start Date', flex: 2, alignment: Alignment.centerRight),
                            EnterpriseDataColumn(label: 'Actions', flex: 2, alignment: Alignment.center),
                          ],
                          data: engagements,
                          onAdd: () => _showAddEngagementDialog(context),
                          onExport: () {},
                          rowBuilder: (eng, isEven) {
                            return Container(
                              color: isEven ? theme.colorScheme.surface : theme.colorScheme.surfaceVariant.withOpacity(.2),
                              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                              child: Row(
                                children: [
                                  Expanded(flex: 3, child: Text(eng.name, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500))),
                                  Expanded(flex: 2, child: Text(eng.clientId, style: theme.textTheme.bodySmall)),
                                  Expanded(
                                    flex: 2,
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: eng.status == 'Active' ? Colors.blue.shade50 : Colors.green.shade50,
                                          borderRadius: BorderRadius.circular(20),
                                        ),
                                        child: Text(eng.status, style: TextStyle(color: eng.status == 'Active' ? Colors.blue.shade700 : Colors.green.shade700, fontSize: 12)),
                                      ),
                                    ),
                                  ),
                                  Expanded(flex: 2, child: Text(eng.startDate.toString().split(' ')[0], style: theme.textTheme.bodySmall)),
                                  Expanded(
                                    flex: 2,
                                    child: Align(
                                      alignment: Alignment.center,
                                      child: IconButton(
                                        icon: const Icon(Icons.dashboard_customize, size: 20),
                                        onPressed: () => context.go('/audit_board/${eng.id}'),
                                        tooltip: 'لوحة المراجعة',
                                        color: theme.colorScheme.primary,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
