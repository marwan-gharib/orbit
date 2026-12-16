import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_job_positions/data/datasources/remote/job_positions_remote_data_source.dart';
import 'package:orbit/features/hr_job_positions/data/repositories/job_positions_repository_impl.dart';
import 'package:orbit/features/hr_job_positions/domain/repositories/job_positions_repository.dart';
import 'package:orbit/features/hr_job_positions/domain/usecases/get_job_positions_usecase.dart';
import 'package:orbit/features/hr_job_positions/presentation/cubits/job_position_list/job_position_list_cubit.dart';

/// Registers the hr_job_positions feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrJobPositionsModule(GetIt getIt) async {
  getIt.registerLazySingleton<JobPositionsRemoteDataSource>(
    () => JobPositionsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<JobPositionsRepository>(
    () => JobPositionsRepositoryImpl(getIt<JobPositionsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetJobPositionsUseCase>(
    () => GetJobPositionsUseCase(getIt<JobPositionsRepository>()),
  );
  getIt.registerFactory<JobPositionListCubit>(
    () => JobPositionListCubit(getIt<GetJobPositionsUseCase>()),
  );
}
