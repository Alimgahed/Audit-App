import 'package:audit_flow/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../../data/models/audit_program_model.dart';
import '../../../data/models/risk_model.dart';
import '../../cubit/audit_board_cubit.dart';
import '../../widgets/risk_management_view.dart';

class AuditBoardPage extends StatefulWidget {
  final String engagementId;

  const AuditBoardPage({super.key, required this.engagementId});

  @override
  State<AuditBoardPage> createState() => _AuditBoardPageState();
}

class _AuditBoardPageState extends State<AuditBoardPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    context.read<AuditBoardCubit>().loadBoardData(widget.engagementId);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EnterpriseBreadcrumbs(
          items: [
            BreadcrumbItem(label: l10n.home, route: '/'),
            BreadcrumbItem(label: l10n.engagements, route: '/audit'),
            BreadcrumbItem(label: 'لوحة المراجعة (Audit Board)'),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'لوحة المراجعة التفاعلية',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        TabBar(
          controller: _tabController,
          labelColor: theme.colorScheme.primary,
          unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
          indicatorColor: theme.colorScheme.primary,
          tabs: const [
            Tab(icon: Icon(Icons.warning_amber), text: 'المخاطر'),
            Tab(icon: Icon(Icons.list_alt), text: 'برامج المراجعة'),
            Tab(icon: Icon(Icons.fact_check_outlined), text: 'أوراق العمل'),
            Tab(icon: Icon(Icons.forum_outlined), text: 'الملاحظات والردود'),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: BlocBuilder<AuditBoardCubit, AuditBoardState>(
            builder: (context, state) {
              return state.when(
                initial: () => const Center(child: CircularProgressIndicator()),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (msg) => Center(child: Text('خطأ: \$msg')),
                loaded: (risks, programs, procedures, evidence, notes) {
                  return TabBarView(
                    controller: _tabController,
                    children: [
                      _buildRisksTab(context, risks),
                      _buildProgramsTab(context, programs),
                      const Center(
                        child: Text('أوراق العمل والأدلة - تحت الإنشاء'),
                      ),
                      const Center(
                        child: Text('الملاحظات وردود الإدارة - تحت الإنشاء'),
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

  Widget _buildRisksTab(BuildContext context, List<RiskModel> risks) {
    return RiskManagementView(
      risks: risks,
      onAddRisk: (risk) {
        context.read<AuditBoardCubit>().addRisk(risk);
      },
    );
  }

  Widget _buildProgramsTab(
    BuildContext context,
    List<AuditProgramModel> programs,
  ) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: ElevatedButton.icon(
            onPressed: () {
              final newProg = AuditProgramModel(
                id: DateTime.now().toString(),
                engagementId: widget.engagementId,
                title: 'برنامج الإيرادات (اختبار)',
                area: 'Revenue',
                objective: 'التحقق من صحة الإيرادات...',
                status: 'In Progress',
              );
              context.read<AuditBoardCubit>().addProgram(newProg);
            },
            icon: const Icon(Icons.add),
            label: const Text('إضافة برنامج'),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            itemCount: programs.length,
            itemBuilder: (ctx, i) {
              final prog = programs[i];
              return Card(
                child: ListTile(
                  leading: const Icon(Icons.list_alt, color: Colors.blue),
                  title: Text(prog.title),
                  subtitle: Text(
                    'المنطقة: ${prog.area} | الهدف: ${prog.objective}',
                  ),
                  trailing: Chip(label: Text(prog.status)),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
