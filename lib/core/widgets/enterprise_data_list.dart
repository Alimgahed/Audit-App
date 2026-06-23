import 'package:flutter/material.dart';

class EnterpriseDataColumn {
  final String label;
  final int flex;
  final Alignment alignment;

  const EnterpriseDataColumn({
    required this.label,
    required this.flex,
    this.alignment = Alignment.centerRight,
  });
}

class EnterpriseDataList<T> extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<EnterpriseDataColumn> columns;
  final List<T> data;
  final Widget Function(T item, bool isEven) rowBuilder;
  final VoidCallback? onAdd;
  final VoidCallback? onExport;
  final String addLabel;
  final Widget? filterBar;

  const EnterpriseDataList({
    super.key,
    required this.title,
    this.subtitle = '',
    required this.columns,
    required this.data,
    required this.rowBuilder,
    this.onAdd,
    this.onExport,
    this.addLabel = 'إضافة',
    this.filterBar,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Page Header ──────────────────
        Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: theme.textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w700)),
                if (subtitle.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant)),
                ],
              ],
            ),
            const Spacer(),
            if (onExport != null) ...[
              OutlinedButton.icon(
                onPressed: onExport,
                icon: const Icon(Icons.download_outlined, size: 18),
                label: const Text('تصدير'),
              ),
              const SizedBox(width: 10),
            ],
            if (onAdd != null)
              FilledButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add, size: 18),
                label: Text(addLabel),
              ),
          ],
        ),
        const SizedBox(height: 24),

        if (filterBar != null) ...[
          filterBar!,
          const SizedBox(height: 16),
        ],

        // ── Table ────────────────────────
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor.withOpacity(.4)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.02),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              children: [
                // Header Row
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceVariant.withOpacity(.3),
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    border: Border(bottom: BorderSide(color: theme.dividerColor.withOpacity(.6))),
                  ),
                  child: Row(
                    children: columns.map((col) {
                      return Expanded(
                        flex: col.flex,
                        child: Align(
                          alignment: col.alignment,
                          child: Text(
                            col.label,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Table rows
                Expanded(
                  child: ListView.separated(
                    itemCount: data.length,
                    separatorBuilder: (_, __) => Divider(
                      height: 1,
                      color: theme.dividerColor.withOpacity(.5),
                    ),
                    itemBuilder: (ctx, i) => rowBuilder(data[i], i.isEven),
                  ),
                ),

                // Footer
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceVariant.withOpacity(.3),
                    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
                    border: Border(top: BorderSide(color: theme.dividerColor.withOpacity(.6))),
                  ),
                  child: Row(
                    children: [
                      Text(
                        'إجمالي النتائج: ${data.length}',
                        style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
