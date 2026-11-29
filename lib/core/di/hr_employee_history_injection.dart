import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_employee_history/data/datasources/remote/employee_history_remote_data_source.dart';
import 'package:orbit/features/hr_employee_history/data/repositories/employee_history_repository_impl.dart';
import 'package:orbit/features/hr_employee_history/domain/repositories/employee_history_repository.dart';
import 'package:orbit/features/hr_employee_history/domain/usecases/get_employee_history_usecase.dart';
import 'package:orbit/features/hr_employee_history/domain/usecases/get_history_entry_usecase.dart';
import 'package:orbit/features/hr_employee_history/presentation/blocs/employee_history_list/employee_history_list_bloc.dart';
import 'package:orbit/features/hr_employee_history/presentation/cubits/history_entry_details/history_entry_details_cubit.dart';

/// Registers the hr_employee_history feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrEmployeeHistoryModule(GetIt getIt) async {
  getIt.registerLazySingleton<EmployeeHistoryRemoteDataSource>(
    () => EmployeeHistoryRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<EmployeeHistoryRepository>(
    () =>
        EmployeeHistoryRepositoryImpl(getIt<EmployeeHistoryRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetEmployeeHistoryUseCase>(
    () => GetEmployeeHistoryUseCase(getIt<EmployeeHistoryRepository>()),
  );
  getIt.registerLazySingleton<GetHistoryEntryUseCase>(
    () => GetHistoryEntryUseCase(getIt<EmployeeHistoryRepository>()),
  );
  getIt.registerFactory<EmployeeHistoryListBloc>(
    () => EmployeeHistoryListBloc(getIt<GetEmployeeHistoryUseCase>()),
  );
  getIt.registerFactory<HistoryEntryDetailsCubit>(
    () => HistoryEntryDetailsCubit(getIt<GetHistoryEntryUseCase>()),
  );
}
