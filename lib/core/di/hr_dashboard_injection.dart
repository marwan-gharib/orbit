import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_dashboard/data/datasources/remote/hr_dashboard_remote_data_source.dart';
import 'package:orbit/features/hr_dashboard/data/repositories/hr_dashboard_repository_impl.dart';
import 'package:orbit/features/hr_dashboard/domain/repositories/hr_dashboard_repository.dart';
import 'package:orbit/features/hr_dashboard/domain/usecases/get_hr_dashboard_usecase.dart';
import 'package:orbit/features/hr_dashboard/presentation/cubits/hr_dashboard/hr_dashboard_cubit.dart';

/// Registers the hr_dashboard feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrDashboardModule(GetIt getIt) async {
  getIt.registerLazySingleton<HrDashboardRemoteDataSource>(
    () => HrDashboardRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<HrDashboardRepository>(
    () => HrDashboardRepositoryImpl(getIt<HrDashboardRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetHrDashboardUseCase>(
    () => GetHrDashboardUseCase(getIt<HrDashboardRepository>()),
  );
  getIt.registerFactory<HrDashboardCubit>(
    () => HrDashboardCubit(getIt<GetHrDashboardUseCase>()),
  );
}
