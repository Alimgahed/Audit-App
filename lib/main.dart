import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:audit_flow/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/di/injection_container.dart' as di;
import 'features/crm/presentation/cubit/client_cubit.dart';
import 'features/audit/presentation/cubit/engagement_cubit.dart';
import 'features/audit/presentation/cubit/audit_board_cubit.dart';
import 'features/crm/presentation/cubit/service_catalog_cubit.dart';
import 'features/hr/presentation/cubit/hr_cubit.dart';
import 'features/administration/presentation/cubit/master_data_cubit.dart';
import 'features/auth/presentation/cubit/auth_cubit.dart';
import 'core/utils/dummy_data_generator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  di.init();
  await DummyDataGenerator.seedDatabase();
  runApp(const AuditFlowApp());
}

class AuditFlowApp extends StatefulWidget {
  const AuditFlowApp({super.key});

  static void setLocale(BuildContext context, Locale newLocale) {
    _AuditFlowAppState? state = context.findAncestorStateOfType<_AuditFlowAppState>();
    state?.setLocale(newLocale);
  }

  @override
  State<AuditFlowApp> createState() => _AuditFlowAppState();
}

class _AuditFlowAppState extends State<AuditFlowApp> {
  Locale _locale = const Locale('ar'); // Default to Arabic for Egypt

  void setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => di.sl<ClientCubit>()..fetchClients()),
        BlocProvider(create: (_) => di.sl<EngagementCubit>()..fetchEngagements()),
        BlocProvider(create: (_) => di.sl<AuditBoardCubit>()),
        BlocProvider(create: (_) => di.sl<ServiceCatalogCubit>()..loadTemplates()),
        BlocProvider(create: (_) => di.sl<HrCubit>()..loadEmployees()),
        BlocProvider(create: (_) => di.sl<MasterDataCubit>()..loadMasterData()),
      ],
      child: MaterialApp.router(
        title: 'Audit Flow',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.router,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('ar'),
          Locale('en'),
        ],
        locale: _locale,
      ),
    );
  }
}
