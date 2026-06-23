import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BreadcrumbItem {
  final String label;
  final String? route;

  BreadcrumbItem({required this.label, this.route});
}

class EnterpriseBreadcrumbs extends StatelessWidget {
  final List<BreadcrumbItem> items;

  const EnterpriseBreadcrumbs({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    List<Widget> breadcrumbWidgets = [];
    
    for (int i = 0; i < items.length; i++) {
      final item = items[i];
      final isLast = i == items.length - 1;
      
      breadcrumbWidgets.add(
        InkWell(
          onTap: isLast || item.route == null ? null : () => context.go(item.route!),
          child: Text(
            item.label,
            style: TextStyle(
              color: isLast 
                  ? Theme.of(context).colorScheme.onSurface 
                  : Theme.of(context).colorScheme.primary,
              fontWeight: isLast ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      );

      if (!isLast) {
        breadcrumbWidgets.add(
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Icon(
              Icons.chevron_right,
              size: 16,
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        );
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: breadcrumbWidgets,
    );
  }
}
