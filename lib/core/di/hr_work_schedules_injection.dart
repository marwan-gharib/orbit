import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_work_schedules/data/datasources/remote/work_schedules_remote_data_source.dart';
import 'package:orbit/features/hr_work_schedules/data/repositories/work_schedules_repository_impl.dart';
import 'package:orbit/features/hr_work_schedules/domain/repositories/work_schedules_repository.dart';
import 'package:orbit/features/hr_work_schedules/domain/usecases/get_work_schedule_usecase.dart';
import 'package:orbit/features/hr_work_schedules/domain/usecases/get_work_schedules_usecase.dart';
import 'package:orbit/features/hr_work_schedules/presentation/blocs/work_schedule_list/work_schedule_list_bloc.dart';
import 'package:orbit/features/hr_work_schedules/presentation/cubits/work_schedule_details/work_schedule_details_cubit.dart';

/// Registers the hr_work_schedules feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrWorkSchedulesModule(GetIt getIt) async {
  getIt.registerLazySingleton<WorkSchedulesRemoteDataSource>(
    () => WorkSchedulesRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<WorkSchedulesRepository>(
    () => WorkSchedulesRepositoryImpl(getIt<WorkSchedulesRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetWorkSchedulesUseCase>(
    () => GetWorkSchedulesUseCase(getIt<WorkSchedulesRepository>()),
  );
  getIt.registerLazySingleton<GetWorkScheduleUseCase>(
    () => GetWorkScheduleUseCase(getIt<WorkSchedulesRepository>()),
  );
  getIt.registerFactory<WorkScheduleListBloc>(
    () => WorkScheduleListBloc(getIt<GetWorkSchedulesUseCase>()),
  );
  getIt.registerFactory<WorkScheduleDetailsCubit>(
    () => WorkScheduleDetailsCubit(getIt<GetWorkScheduleUseCase>()),
  );
}
