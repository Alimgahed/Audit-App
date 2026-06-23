import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../features/dashboard/presentation/pages/admin_dashboard_page.dart';
import '../../features/dashboard/presentation/pages/client_portal_dashboard_page.dart';
import '../../features/dashboard/presentation/pages/team_workload_dashboard_page.dart';
import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../widgets/main_layout.dart';
import '../../features/administration/presentation/pages/master_data_page.dart';
import '../../features/administration/presentation/pages/expenses_list_page.dart';
import '../../features/administration/presentation/pages/third_party_page.dart';
import '../../features/crm/presentation/pages/client_list_page.dart';
import '../../features/crm/presentation/pages/client_details/client_detail_page.dart';
import '../../features/audit/presentation/pages/engagement_list_page.dart';
import '../../features/finance/presentation/pages/finance_dashboard_page.dart';
import '../../features/hr/presentation/pages/employee_list_page.dart';
import '../../features/dms/presentation/pages/document_center_page.dart';
import '../../features/audit/presentation/pages/audit_board/audit_board_page.dart';
import '../../features/crm/presentation/pages/service_templates_page.dart';
import '../../features/crm/presentation/pages/add_client_page.dart';
import '../../features/crm/presentation/pages/contracts/create_contract_page.dart';
import '../../features/crm/presentation/pages/contracts/contract_preview_page.dart';
import '../../features/crm/presentation/pages/contracts/client_portal_simulation_page.dart';
import '../../features/administration/presentation/pages/suppliers_page.dart';
import '../../features/audit/presentation/pages/engagement_dashboard_page.dart';
import '../../features/audit/presentation/pages/audit_file_workspace_page.dart';
import '../../features/audit/presentation/pages/final_report_generator_page.dart';
import '../../features/dashboard/presentation/pages/employee_dashboard_page.dart';
import '../../features/purchasing/presentation/pages/purchasing_dashboard_page.dart';
import '../../features/client_portal/screens/client_dashboard.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    redirect: (context, state) {
      final authState = context.read<AuthCubit>().state;
      final isLoggingIn = state.uri.path == '/login';
      
      if (authState is Unauthenticated) {
        return isLoggingIn ? null : '/login';
      }
      
      if (isLoggingIn) return '/';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainLayout(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/',
              pageBuilder: (context, state) {
                final authState = context.read<AuthCubit>().state;
                Widget dashboard = const EmployeeDashboardPage();
                
                if (authState is Authenticated) {
                  if (authState.role == 'admin' || authState.role == 'partner') {
                    dashboard = const AdminDashboardPage(); // Consider replacing with ExecutiveDashboard for partners later
                  } else if (authState.role == 'client') {
                    dashboard = const ClientDashboard();
                  }
                }

                return NoTransitionPage(
                  key: state.pageKey,
                  child: dashboard,
                );
              },
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/clients',
              pageBuilder: (context, state) => const NoTransitionPage(child: ClientListPage()),
            ),
            GoRoute(
              path: '/clients/add',
              builder: (context, state) => const AddClientPage(),
            ),
            GoRoute(
              path: '/client/:id',
              builder: (context, state) => ClientDetailPage(clientId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/clients/:id/contracts/new',
              builder: (context, state) => CreateContractPage(clientId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/clients/:clientId/contracts/:contractId/preview',
              builder: (context, state) => ContractPreviewPage(
                clientId: state.pathParameters['clientId']!,
                contractId: state.pathParameters['contractId']!,
              ),
            ),
            GoRoute(
              path: '/portal/client/:clientId/contract/:contractId/sign',
              builder: (context, state) => ClientPortalSimulationPage(
                clientId: state.pathParameters['clientId']!,
                contractId: state.pathParameters['contractId']!,
              ),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/engagements',
              pageBuilder: (context, state) => const NoTransitionPage(child: EngagementListPage()),
            ),
            GoRoute(
              path: '/engagements/:id/dashboard',
              builder: (context, state) => EngagementDashboardPage(engagementId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/engagements/:id/workspace',
              builder: (context, state) => AuditFileWorkspacePage(engagementId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/engagements/:id/report',
              builder: (context, state) => FinalReportGeneratorPage(engagementId: state.pathParameters['id']!),
            ),
            GoRoute(
              path: '/audit_board/:id',
              builder: (context, state) => AuditBoardPage(
                engagementId: state.pathParameters['id']!,
              ),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/team',
              pageBuilder: (context, state) => const NoTransitionPage(child: TeamWorkloadDashboardPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/finance',
              pageBuilder: (context, state) => const NoTransitionPage(child: FinanceDashboardPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/hr',
              pageBuilder: (context, state) => const NoTransitionPage(child: EmployeeListPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/dms',
              pageBuilder: (context, state) => const NoTransitionPage(child: DocumentCenterPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/service-catalog',
              pageBuilder: (context, state) => const NoTransitionPage(child: ServiceTemplatesPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/suppliers',
              pageBuilder: (context, state) => const NoTransitionPage(child: SuppliersPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/master-data',
              pageBuilder: (context, state) => const NoTransitionPage(child: MasterDataPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/expenses-list',
              pageBuilder: (context, state) => const NoTransitionPage(child: ExpensesListPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/third-party',
              pageBuilder: (context, state) => const NoTransitionPage(child: ThirdPartyPage()),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/purchasing',
              pageBuilder: (context, state) => const NoTransitionPage(child: PurchasingDashboardPage()),
            ),
          ]),
        ],
      ),
    ],
  );
}
