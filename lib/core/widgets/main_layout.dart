import 'package:audit_flow/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../main.dart' as import_main;
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';

class MainLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainLayout({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Scaffold(
      appBar: isDesktop ? null : AppBar(title: Text(l10n.appTitle)),
      drawer: isDesktop ? null : _buildSidebar(context, l10n),
      body: Row(
        children: [
          if (isDesktop) _buildSidebar(context, l10n),
          Expanded(
            child: Column(
              children: [
                if (isDesktop) _buildDesktopAppBar(context, l10n),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: navigationShell,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopAppBar(BuildContext context, AppLocalizations l10n) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 16),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                border: InputBorder.none,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          TextButton.icon(
            onPressed: () {
              final currentLocale = Localizations.localeOf(context);
              import_main.AuditFlowApp.setLocale(
                context,
                currentLocale.languageCode == 'ar'
                    ? const Locale('en')
                    : const Locale('ar'),
              );
            },
            icon: const Icon(Icons.language, size: 18),
            label: Text(l10n.language),
          ),
          const SizedBox(width: 16),
          const CircleAvatar(child: Icon(Icons.person)),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context, AppLocalizations l10n) {
    final authState = context.watch<AuthCubit>().state;
    String role = '';
    if (authState is Authenticated) {
      role = authState.role;
    }

    if (role == 'client') {
      return const SizedBox.shrink(); // Client sees no sidebar in this layout
    }

    final bool isEmployee = role == 'employee';
    final bool isAdmin = role == 'admin';

    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SizedBox(
        width: 260,
        child: Column(
          children: [
            Container(
              height: 80,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'HL',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hisham Labib & Co.',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'هشام لبيب وشركاه',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Theme.of(
                              context,
                            ).colorScheme.onSurface.withOpacity(0.6),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                children: [
                  if (isAdmin || isEmployee)
                    _SidebarItem(
                      icon: Icons.dashboard_outlined,
                      title: l10n.dashboard,
                      isSelected: navigationShell.currentIndex == 0,
                      onTap: () => navigationShell.goBranch(
                        0,
                        initialLocation: navigationShell.currentIndex == 0,
                      ),
                    ),
                  if (isAdmin)
                    _SidebarItem(
                      icon: Icons.people_outline,
                      title: l10n.crmAndClients,
                      isSelected: navigationShell.currentIndex == 1,
                      onTap: () => navigationShell.goBranch(
                        1,
                        initialLocation: navigationShell.currentIndex == 1,
                      ),
                    ),
                  if (role == 'admin')
                    _SidebarItem(
                      icon: Icons.assignment_outlined,
                      title: l10n.engagements,
                      isSelected: navigationShell.currentIndex == 2,
                      onTap: () => navigationShell.goBranch(
                        2,
                        initialLocation: navigationShell.currentIndex == 2,
                      ),
                    ),
                  if (role == 'admin')
                    _SidebarItem(
                      icon: Icons.groups_outlined,
                      title: 'فريق العمل',
                      isSelected: navigationShell.currentIndex == 3,
                      onTap: () => navigationShell.goBranch(
                        3,
                        initialLocation: navigationShell.currentIndex == 3,
                      ),
                    ),
                  if (role == 'admin')
                    _SidebarItem(
                      icon: Icons.attach_money_outlined,
                      title: l10n.financeAndBilling,
                      isSelected: navigationShell.currentIndex == 4,
                      onTap: () => navigationShell.goBranch(
                        4,
                        initialLocation: navigationShell.currentIndex == 4,
                      ),
                    ),
                  if (isAdmin)
                    _SidebarItem(
                      icon: Icons.people_outline,
                      title: l10n.hrAndPayroll,
                      isSelected: navigationShell.currentIndex == 5,
                      onTap: () => navigationShell.goBranch(
                        5,
                        initialLocation: navigationShell.currentIndex == 5,
                      ),
                    ),
                  if (isAdmin || isEmployee)
                    _SidebarItem(
                      icon: Icons.folder_open_outlined,
                      title: 'إدارة المستندات (DMS)', // Document Center
                      isSelected: navigationShell.currentIndex == 6,
                      onTap: () => navigationShell.goBranch(
                        6,
                        initialLocation: navigationShell.currentIndex == 6,
                      ),
                    ),
                  if (isAdmin || isEmployee)
                    _SidebarItem(
                      icon: Icons.design_services_outlined,
                      title: 'دليل الخدمات', // Service Catalog
                      isSelected: navigationShell.currentIndex == 7,
                      onTap: () => navigationShell.goBranch(
                        7,
                        initialLocation: navigationShell.currentIndex == 7,
                      ),
                    ),
                  if (isAdmin)
                    _SidebarItem(
                      icon: Icons.inventory_2_outlined,
                      title: 'الموردين والجهات', // Suppliers
                      isSelected: navigationShell.currentIndex == 8,
                      onTap: () => navigationShell.goBranch(
                        8,
                        initialLocation: navigationShell.currentIndex == 8,
                      ),
                    ),
                  if (isAdmin)
                    _SidebarItem(
                      icon: Icons.settings_outlined,
                      title: 'البيانات الأساسية', // Master Data
                      isSelected: navigationShell.currentIndex == 9,
                      onTap: () => navigationShell.goBranch(
                        9,
                        initialLocation: navigationShell.currentIndex == 9,
                      ),
                    ),
                  if (isAdmin)
                    _SidebarItem(
                      icon: Icons.list_alt,
                      title: 'قائمة المصروفات', // Expenses List
                      isSelected: navigationShell.currentIndex == 10,
                      onTap: () => navigationShell.goBranch(
                        10,
                        initialLocation: navigationShell.currentIndex == 10,
                      ),
                    ),
                  if (isAdmin)
                    _SidebarItem(
                      icon: Icons.handshake_outlined,
                      title: 'الجهات الخارجية', // Third Party
                      isSelected: navigationShell.currentIndex == 11,
                      onTap: () => navigationShell.goBranch(
                        11,
                        initialLocation: navigationShell.currentIndex == 11,
                      ),
                    ),
                  if (isAdmin || isEmployee)
                    _SidebarItem(
                      icon: Icons.shopping_cart_outlined,
                      title: 'المشتريات والأصول', // Purchasing
                      isSelected: navigationShell.currentIndex == 12,
                      onTap: () => navigationShell.goBranch(
                        12,
                        initialLocation: navigationShell.currentIndex == 12,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isSelected;

  const _SidebarItem({
    required this.icon,
    required this.title,
    required this.onTap,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isSelected
        ? theme.colorScheme.primary
        : theme.colorScheme.onSurface.withValues(alpha: 0.7);
    final bgColor = isSelected
        ? theme.colorScheme.primary.withValues(alpha: 0.1)
        : Colors.transparent;

    return ListTile(
      leading: Icon(icon, color: color),
      title: Text(
        title,
        style: TextStyle(
          color: color,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedTileColor: bgColor,
      onTap: () {
        onTap();
        if (Scaffold.of(context).hasDrawer &&
            Scaffold.of(context).isDrawerOpen) {
          Navigator.of(context).pop();
        }
      },
    );
  }
}
