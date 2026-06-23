import 'package:get_it/get_it.dart';
import '../../features/crm/domain/repositories/client_repository.dart';
import '../../features/crm/data/repositories/client_repository_impl.dart';
import '../../features/crm/presentation/cubit/client_cubit.dart';
import '../../features/audit/domain/repositories/engagement_repository.dart';
import '../../features/audit/data/repositories/engagement_repository_impl.dart';
import '../../features/audit/presentation/cubit/engagement_cubit.dart';
import '../../features/audit/presentation/cubit/audit_board_cubit.dart';
import '../../features/crm/presentation/cubit/service_catalog_cubit.dart';
import '../../features/hr/presentation/cubit/hr_cubit.dart';
import '../../features/administration/presentation/cubit/master_data_cubit.dart';

final sl = GetIt.instance;

void init() {
  // Repositories
  sl.registerLazySingleton<ClientRepository>(() => ClientRepositoryImpl());
  sl.registerLazySingleton<EngagementRepository>(() => EngagementRepositoryImpl());

  // Cubits
  sl.registerFactory(() => ClientCubit(repository: sl()));
  sl.registerFactory(() => EngagementCubit(repository: sl()));
  sl.registerFactory(() => AuditBoardCubit());
  sl.registerFactory(() => ServiceCatalogCubit());
  sl.registerFactory(() => HrCubit());
  sl.registerFactory(() => MasterDataCubit());
}
