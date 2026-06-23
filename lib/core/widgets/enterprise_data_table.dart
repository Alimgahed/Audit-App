import 'package:flutter/material.dart';

class EnterpriseDataTable<T> extends StatelessWidget {
  final String title;
  final List<String> columns;
  final List<T> data;
  final List<DataCell> Function(T item) rowBuilder;
  final VoidCallback? onAdd;
  final VoidCallback? onExport;

  const EnterpriseDataTable({
    super.key,
    required this.title,
    required this.columns,
    required this.data,
    required this.rowBuilder,
    this.onAdd,
    this.onExport,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Row(
                  children: [
                    if (onExport != null)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.download_outlined, size: 18),
                        label: const Text('Export'),
                        onPressed: onExport,
                      ),
                    if (onAdd != null) ...[
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add, size: 18),
                        label: const Text('Add New'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: onAdd,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          // Table
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  headingTextStyle: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                  columns: columns.map((c) => DataColumn(label: Text(c))).toList(),
                  rows: data.map((item) {
                    return DataRow(cells: rowBuilder(item));
                  }).toList(),
                ),
              ),
            ),
          ),
          // Pagination Placeholder
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text('Rows per page: 10'),
                const SizedBox(width: 24),
                const Text('1-10 of 100'),
                const SizedBox(width: 24),
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
