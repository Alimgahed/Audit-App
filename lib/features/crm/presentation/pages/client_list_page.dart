import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audit_flow/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/enterprise_data_table.dart';
import '../../../../core/widgets/enterprise_breadcrumbs.dart';
import '../../../../core/widgets/loading_shimmer.dart';
import '../../../../core/widgets/empty_state_widget.dart';
import '../../data/models/client_model.dart';
import '../cubit/client_cubit.dart';
import '../../../../core/widgets/enterprise_summary_cards.dart';

// ─────────────────────────────────────────────
// CLIENT LIST PAGE
// ─────────────────────────────────────────────
class ClientListPage extends StatefulWidget {
  const ClientListPage({super.key});

  @override
  State<ClientListPage> createState() => _ClientListPageState();
}

class _ClientListPageState extends State<ClientListPage> {
  // ── State ──────────────────────────────────
  String _searchQuery = '';
  String _statusFilter = 'الكل';
  String _industryFilter = 'الكل';
  String _sortField = 'nameAr';
  bool _sortAscending = true;
  final TextEditingController _searchController = TextEditingController();

  // ── Static filter options ──────────────────
  static const _statusOptions = ['الكل', 'عميل حالي', 'عميل سابق'];
  static const _sortOptions = {
    'nameAr': 'الاسم',
    'clientCode': 'الكود',
    'industry': 'القطاع',
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // ── Helpers ────────────────────────────────
  List<ClientModel> _applyFilters(List<ClientModel> clients) {
    var list = clients.where((c) {
      final matchesSearch = _searchQuery.isEmpty ||
          c.nameAr.contains(_searchQuery) ||
          c.nameEn.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          c.clientCode.contains(_searchQuery);
      final matchesStatus = _statusFilter == 'الكل' ||
          (_statusFilter == 'عميل حالي' && c.isCurrentClient) ||
          (_statusFilter == 'عميل سابق' && !c.isCurrentClient);
      final matchesIndustry =
          _industryFilter == 'الكل' || c.industry == _industryFilter;
      return matchesSearch && matchesStatus && matchesIndustry;
    }).toList();

    list.sort((a, b) {
      int cmp;
      switch (_sortField) {
        case 'clientCode':
          cmp = a.clientCode.compareTo(b.clientCode);
          break;
        case 'industry':
          cmp = a.industry.compareTo(b.industry);
          break;
        default:
          cmp = a.nameAr.compareTo(b.nameAr);
      }
      return _sortAscending ? cmp : -cmp;
    });

    return list;
  }

  List<String> _extractIndustries(List<ClientModel> clients) {
    final industries = clients.map((c) => c.industry).toSet().toList()..sort();
    return ['الكل', ...industries];
  }

  // ── Summary Stats ──────────────────────────
  Map<String, int> _calcStats(List<ClientModel> clients) => {
        'total': clients.length,
        'current': clients.where((c) => c.isCurrentClient).length,
        'former': clients.where((c) => !c.isCurrentClient).length,
        'industries': clients.map((c) => c.industry).toSet().length,
      };

  // ── Dialogs ────────────────────────────────
  void _showAddClientDialog(BuildContext context) {
    final nameArController = TextEditingController();
    final nameEnController = TextEditingController();
    final codeController = TextEditingController();
    String selectedType = 'شركة مساهمة';
    String selectedIndustry = 'عقارات';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Theme.of(ctx)
                              .colorScheme
                              .primaryContainer
                              .withOpacity(.6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.person_add_outlined,
                            color: Theme.of(ctx).colorScheme.primary,
                            size: 20),
                      ),
                      const SizedBox(width: 12),
                      Text('إضافة عميل جديد',
                          style: Theme.of(ctx)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(ctx),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(height: 1),
                  const SizedBox(height: 20),
                  // Form fields
                  Row(children: [
                    Expanded(
                        child: _DialogField(
                            controller: nameArController,
                            label: 'الاسم بالعربية',
                            hint: 'شركة الفيصل للاستثمار')),
                    const SizedBox(width: 12),
                    Expanded(
                        child: _DialogField(
                            controller: nameEnController,
                            label: 'الاسم بالإنجليزية',
                            hint: 'Al-Faisal Investment Co.')),
                  ]),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(
                        child: _DialogField(
                            controller: codeController,
                            label: 'كود العميل',
                            hint: 'CLT-2025-XXXX')),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _DialogDropdown(
                        label: 'نوع العميل',
                        value: selectedType,
                        items: const [
                          'شركة مساهمة',
                          'شركة محدودة',
                          'مؤسسة فردية',
                          'هيئة حكومية',
                        ],
                        onChanged: (v) =>
                            setDialogState(() => selectedType = v!),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 14),
                  _DialogDropdown(
                    label: 'القطاع',
                    value: selectedIndustry,
                    items: const [
                      'عقارات',
                      'تقنية',
                      'تجزئة',
                      'تصنيع',
                      'خدمات مالية',
                      'صحة',
                      'تعليم',
                      'أخرى',
                    ],
                    onChanged: (v) =>
                        setDialogState(() => selectedIndustry = v!),
                  ),
                  const SizedBox(height: 28),
                  const Divider(height: 1),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('إلغاء'),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        onPressed: () {
                          // context.read<ClientCubit>().addClient(...)
                          Navigator.pop(ctx);
                        },
                        icon: const Icon(Icons.check, size: 18),
                        label: const Text('حفظ العميل'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showDeleteConfirmDialog(BuildContext context, ClientModel client) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: Row(children: [
          Icon(Icons.warning_amber_rounded,
              color: Theme.of(ctx).colorScheme.error),
          const SizedBox(width: 8),
          const Text('حذف العميل'),
        ]),
        content: Text('هل أنت متأكد من حذف "${client.nameAr}"؟\n'
            'لا يمكن التراجع عن هذا الإجراء.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء')),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () {
              // context.read<ClientCubit>().deleteClient(client.id)
              Navigator.pop(ctx);
            },
            child: const Text('حذف'),
          ),
        ],
      ),
    );
  }

  // ── Build ──────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocBuilder<ClientCubit, ClientState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Breadcrumbs ──────────────────
            EnterpriseBreadcrumbs(
              items: [
                BreadcrumbItem(label: l10n.home, route: '/'),
                BreadcrumbItem(label: l10n.crmAndClients),
              ],
            ),
            const SizedBox(height: 20),

            // ── Page Header ──────────────────
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.crmAndClients,
                        style: theme.textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text('إدارة بيانات العملاء ومتابعة علاقات الأعمال',
                        style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
                const Spacer(),
                OutlinedButton.icon(
                  onPressed: () {/* export */},
                  icon: const Icon(Icons.download_outlined, size: 18),
                  label: const Text('تصدير'),
                ),
                const SizedBox(width: 10),
                FilledButton.icon(
                  onPressed: () => _showAddClientDialog(context),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('إضافة عميل'),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── Stats Row ────────────────────
            state.maybeWhen(
              loaded: (clients) {
                final stats = _calcStats(clients);
                return EnterpriseSummaryCards(
                  cards: [
                    EnterpriseSummaryCardModel(
                      label: 'إجمالي العملاء',
                      value: stats['total'].toString(),
                      icon: Icons.people_outline,
                      iconColor: theme.colorScheme.primary,
                      bgColor: theme.colorScheme.primaryContainer.withOpacity(.4),
                    ),
                    EnterpriseSummaryCardModel(
                      label: 'عملاء حاليون',
                      value: stats['current'].toString(),
                      icon: Icons.check_circle_outline,
                      iconColor: Colors.green.shade700,
                      bgColor: Colors.green.shade50,
                    ),
                    EnterpriseSummaryCardModel(
                      label: 'عملاء سابقون',
                      value: stats['former'].toString(),
                      icon: Icons.history,
                      iconColor: Colors.grey.shade600,
                      bgColor: Colors.grey.shade100,
                    ),
                    EnterpriseSummaryCardModel(
                      label: 'القطاعات',
                      value: stats['industries'].toString(),
                      icon: Icons.category_outlined,
                      iconColor: Colors.purple.shade600,
                      bgColor: Colors.purple.shade50,
                    ),
                  ],
                );
              },
              orElse: () => const _StatsRowShimmer(),
            ),
            const SizedBox(height: 20),

            // ── Filter Bar ───────────────────
            _FilterBar(
              searchController: _searchController,
              statusFilter: _statusFilter,
              statusOptions: _statusOptions,
              industryFilter: _industryFilter,
              industryOptions: state.maybeWhen(
                loaded: (c) => _extractIndustries(c),
                orElse: () => const ['الكل'],
              ),
              sortField: _sortField,
              sortOptions: _sortOptions,
              sortAscending: _sortAscending,
              onSearchChanged: (v) => setState(() => _searchQuery = v),
              onStatusChanged: (v) => setState(() => _statusFilter = v),
              onIndustryChanged: (v) => setState(() => _industryFilter = v),
              onSortChanged: (field, asc) =>
                  setState(() { _sortField = field; _sortAscending = asc; }),
              onClearFilters: () => setState(() {
                _searchQuery = '';
                _statusFilter = 'الكل';
                _industryFilter = 'الكل';
                _searchController.clear();
              }),
            ),
            const SizedBox(height: 16),

            // ── Table ────────────────────────
            Expanded(
              child: state.when(
                initial: () => const SizedBox(),
                loading: () => const EnterpriseLoadingShimmer(height: 400),
                error: (msg) => _ErrorState(message: msg),
                loaded: (clients) {
                  final filtered = _applyFilters(clients);
                  if (clients.isEmpty) {
                    return EmptyStateWidget(
                      icon: Icons.people_outline,
                      title: 'لا يوجد عملاء',
                      description: 'قم بإضافة أول عميل للبدء',
                      actionLabel: l10n.addNew,
                      onActionPressed: () => _showAddClientDialog(context),
                    );
                  }
                  if (filtered.isEmpty) {
                    return _NoResultsState(
                      onClear: () => setState(() {
                        _searchQuery = '';
                        _statusFilter = 'الكل';
                        _industryFilter = 'الكل';
                        _searchController.clear();
                      }),
                    );
                  }
                  return _ClientTable(
                    clients: filtered,
                    onView: (c) => context.go('/client/${c.id}'),
                    onEdit: (c) => _showAddClientDialog(context),
                    onDelete: (c) => _showDeleteConfirmDialog(context, c),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// Shimmer placeholder for stats
class _StatsRowShimmer extends StatelessWidget {
  const _StatsRowShimmer();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
          4,
          (i) => Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i < 3 ? 12 : 0),
                  child: Container(
                    height: 72,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              )),
    );
  }
}

// ─────────────────────────────────────────────
// FILTER BAR
// ─────────────────────────────────────────────
class _FilterBar extends StatelessWidget {
  final TextEditingController searchController;
  final String statusFilter;
  final List<String> statusOptions;
  final String industryFilter;
  final List<String> industryOptions;
  final String sortField;
  final Map<String, String> sortOptions;
  final bool sortAscending;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<String> onStatusChanged;
  final ValueChanged<String> onIndustryChanged;
  final void Function(String, bool) onSortChanged;
  final VoidCallback onClearFilters;

  const _FilterBar({
    required this.searchController,
    required this.statusFilter,
    required this.statusOptions,
    required this.industryFilter,
    required this.industryOptions,
    required this.sortField,
    required this.sortOptions,
    required this.sortAscending,
    required this.onSearchChanged,
    required this.onStatusChanged,
    required this.onIndustryChanged,
    required this.onSortChanged,
    required this.onClearFilters,
  });

  bool get _hasActiveFilters =>
      statusFilter != 'الكل' ||
      industryFilter != 'الكل' ||
      searchController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor.withOpacity(.6)),
      ),
      child: Row(
        children: [
          // Search
          Expanded(
            flex: 3,
            child: SizedBox(
              height: 40,
              child: TextField(
                controller: searchController,
                onChanged: onSearchChanged,
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  hintText: 'بحث بالاسم أو الكود...',
                  prefixIcon:
                      const Icon(Icons.search_outlined, size: 18),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                        BorderSide(color: theme.dividerColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide:
                        BorderSide(color: theme.dividerColor),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 12),
                  isDense: true,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),

          // Status filter
          _CompactDropdown(
            value: statusFilter,
            items: statusOptions,
            label: 'الحالة',
            onChanged: onStatusChanged,
          ),
          const SizedBox(width: 10),

          // Industry filter
          _CompactDropdown(
            value: industryFilter,
            items: industryOptions,
            label: 'القطاع',
            onChanged: onIndustryChanged,
          ),
          const SizedBox(width: 10),

          // Sort
          _CompactDropdown(
            value: sortField,
            items: sortOptions.keys.toList(),
            itemLabels: sortOptions,
            label: 'ترتيب',
            onChanged: (v) => onSortChanged(v, sortAscending),
            trailing: IconButton(
              visualDensity: VisualDensity.compact,
              icon: Icon(
                sortAscending
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                size: 16,
              ),
              tooltip:
                  sortAscending ? 'تصاعدي' : 'تنازلي',
              onPressed: () => onSortChanged(sortField, !sortAscending),
            ),
          ),

          // Clear filters
          if (_hasActiveFilters) ...[
            const SizedBox(width: 8),
            TextButton.icon(
              onPressed: onClearFilters,
              icon: const Icon(Icons.close, size: 16),
              label: const Text('مسح'),
              style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
                visualDensity: VisualDensity.compact,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CLIENT TABLE
// ─────────────────────────────────────────────
class _ClientTable extends StatelessWidget {
  final List<ClientModel> clients;
  final void Function(ClientModel) onView;
  final void Function(ClientModel) onEdit;
  final void Function(ClientModel) onDelete;

  const _ClientTable({
    required this.clients,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor.withOpacity(.6)),
      ),
      child: Column(
        children: [
          // Table header
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant.withOpacity(.4),
              borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12)),
              border: Border(
                  bottom: BorderSide(
                      color: theme.dividerColor.withOpacity(.6))),
            ),
            child: Row(
              children: [
                _TableHeaderCell('الكود', flex: 2),
                _TableHeaderCell('اسم العميل', flex: 4),
                _TableHeaderCell('الحالة', flex: 2),
                _TableHeaderCell('القطاع', flex: 3),
                _TableHeaderCell('المدينة', flex: 2),
                _TableHeaderCell('جهة الاتصال', flex: 3),
                _TableHeaderCell('إجراءات', flex: 2,
                    alignment: Alignment.center),
              ],
            ),
          ),

          // Table rows
          Expanded(
            child: ListView.separated(
              itemCount: clients.length,
              separatorBuilder: (_, __) => Divider(
                height: 1,
                color: theme.dividerColor.withOpacity(.5),
              ),
              itemBuilder: (ctx, i) => _ClientRow(
                client: clients[i],
                isEven: i.isEven,
                onView: () => onView(clients[i]),
                onEdit: () => onEdit(clients[i]),
                onDelete: () => onDelete(clients[i]),
              ),
            ),
          ),

          // Footer
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceVariant.withOpacity(.3),
              borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(12)),
              border: Border(
                  top: BorderSide(
                      color: theme.dividerColor.withOpacity(.6))),
            ),
            child: Row(
              children: [
                Text(
                  'إجمالي النتائج: ${clients.length} عميل',
                  style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TableHeaderCell extends StatelessWidget {
  final String label;
  final int flex;
  final Alignment alignment;

  const _TableHeaderCell(this.label,
      {this.flex = 1, this.alignment = Alignment.centerRight});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Align(
        alignment: alignment,
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color:
                    Theme.of(context).colorScheme.onSurfaceVariant,
                letterSpacing: .3,
              ),
        ),
      ),
    );
  }
}

class _ClientRow extends StatefulWidget {
  final ClientModel client;
  final bool isEven;
  final VoidCallback onView;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _ClientRow({
    required this.client,
    required this.isEven,
    required this.onView,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<_ClientRow> createState() => _ClientRowState();
}

class _ClientRowState extends State<_ClientRow> {
  bool _hovered = false;

  String get _city => widget.client.branches.isNotEmpty
      ? widget.client.branches.first.city
      : '—';

  String get _contactPerson =>
      widget.client.contactPersons.isNotEmpty
          ? widget.client.contactPersons.first.fullName
          : '—';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = widget.client;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onView,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          color: _hovered
              ? theme.colorScheme.primaryContainer.withOpacity(.18)
              : widget.isEven
                  ? theme.colorScheme.surface
                  : theme.colorScheme.surfaceVariant.withOpacity(.2),
          padding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              // Code
              Expanded(
                flex: 2,
                child: Text(c.clientCode,
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    )),
              ),

              // Name + avatar
              Expanded(
                flex: 4,
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        c.nameAr.isNotEmpty ? c.nameAr[0] : '؟',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(c.nameAr,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w500)),
                          if (c.nameEn.isNotEmpty)
                            Text(c.nameEn,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: theme.colorScheme
                                        .onSurfaceVariant)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Status
              Expanded(
                flex: 2,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: _StatusChip(isActive: c.isCurrentClient),
                ),
              ),

              // Industry
              Expanded(
                flex: 3,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.secondaryContainer
                          .withOpacity(.4),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                          color: theme.colorScheme.secondaryContainer),
                    ),
                    child: Text(c.industry,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.secondary,
                            fontWeight: FontWeight.w500)),
                  ),
                ),
              ),

              // City
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    Icon(Icons.location_on_outlined,
                        size: 14,
                        color: theme.colorScheme.onSurfaceVariant),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(_city,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                              color:
                                  theme.colorScheme.onSurfaceVariant)),
                    ),
                  ],
                ),
              ),

              // Contact person
              Expanded(
                flex: 3,
                child: Text(_contactPerson,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall),
              ),

              // Actions
              Expanded(
                flex: 2,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _RowIconButton(
                      icon: Icons.visibility_outlined,
                      tooltip: 'عرض الملف',
                      onTap: widget.onView,
                    ),
                    _RowIconButton(
                      icon: Icons.edit_outlined,
                      tooltip: 'تعديل',
                      onTap: widget.onEdit,
                    ),
                    _RowIconButton(
                      icon: Icons.delete_outline,
                      tooltip: 'حذف',
                      color: Theme.of(context).colorScheme.error,
                      onTap: widget.onDelete,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE SMALL WIDGETS
// ─────────────────────────────────────────────
class _StatusChip extends StatelessWidget {
  final bool isActive;
  const _StatusChip({required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? Colors.green.shade50 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
            color:
                isActive ? Colors.green.shade200 : Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive
                  ? Colors.green.shade600
                  : Colors.grey.shade400,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            isActive ? 'حالي' : 'سابق',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isActive
                  ? Colors.green.shade800
                  : Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}

class _RowIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final Color? color;

  const _RowIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(
            icon,
            size: 17,
            color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _CompactDropdown extends StatelessWidget {
  final String value;
  final List<String> items;
  final Map<String, String>? itemLabels;
  final String label;
  final ValueChanged<String> onChanged;
  final Widget? trailing;

  const _CompactDropdown({
    required this.value,
    required this.items,
    required this.label,
    required this.onChanged,
    this.itemLabels,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final displayValue =
        itemLabels != null ? (itemLabels![value] ?? value) : value;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            border: Border.all(color: theme.dividerColor),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Text(label,
                  style: theme.textTheme.bodySmall),
              isDense: true,
              style: theme.textTheme.bodySmall,
              items: items
                  .map((v) => DropdownMenuItem(
                        value: v,
                        child: Text(itemLabels?[v] ?? v),
                      ))
                  .toList(),
              onChanged: (v) { if (v != null) onChanged(v); },
            ),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

class _DialogField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;

  const _DialogField({
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            isDense: true,
          ),
        ),
      ],
    );
  }
}

class _DialogDropdown extends StatelessWidget {
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DialogDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .labelMedium
                ?.copyWith(fontWeight: FontWeight.w500)),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          value: value,
          decoration: InputDecoration(
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8)),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            isDense: true,
          ),
          items: items
              .map((v) => DropdownMenuItem(value: v, child: Text(v)))
              .toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// EMPTY / ERROR STATES
// ─────────────────────────────────────────────
class _NoResultsState extends StatelessWidget {
  final VoidCallback onClear;
  const _NoResultsState({required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_outlined,
              size: 56,
              color: Theme.of(context).colorScheme.onSurfaceVariant),
          const SizedBox(height: 16),
          Text('لا توجد نتائج تطابق الفلتر',
              style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('جرّب تغيير معايير البحث أو مسح الفلاتر',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: onClear,
            icon: const Icon(Icons.filter_alt_off_outlined, size: 18),
            label: const Text('مسح الفلاتر'),
          ),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.error_outline,
              size: 56,
              color: Theme.of(context).colorScheme.error),
          const SizedBox(height: 16),
          Text('حدث خطأ', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant)),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {
              // context.read<ClientCubit>().loadClients()
            },
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}