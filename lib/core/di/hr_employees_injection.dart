import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/network/session/session_expired_notifier.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/features/hr_employees/data/datasources/remote/employees_remote_data_source.dart';
import 'package:orbit/features/hr_employees/data/repositories/employees_repository_impl.dart';
import 'package:orbit/features/hr_employees/data/services/employee_name_provider_impl.dart';
import 'package:orbit/features/hr_employees/domain/repositories/employees_repository.dart';
import 'package:orbit/features/hr_employees/domain/usecases/get_employee_usecase.dart';
import 'package:orbit/features/hr_employees/domain/usecases/get_employees_usecase.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_details/employee_details_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_list/employee_list_cubit.dart';

/// Registers the hr_employees feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrEmployeesModule(GetIt getIt) async {
  getIt.registerLazySingleton<EmployeesRemoteDataSource>(
    () => EmployeesRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<EmployeesRepository>(
    () => EmployeesRepositoryImpl(getIt<EmployeesRemoteDataSource>()),
  );
  // Core abstraction that attendance and employee skills resolve names
  // through; implemented here so those features never import this one.
  getIt.registerLazySingleton<EmployeeNameProvider>(
    () => EmployeeNameProviderImpl(
      getIt<EmployeesRepository>(),
      getIt<SessionExpiredNotifier>(),
    ),
  );
  getIt.registerLazySingleton<GetEmployeesUseCase>(
    () => GetEmployeesUseCase(getIt<EmployeesRepository>()),
  );
  getIt.registerLazySingleton<GetEmployeeUseCase>(
    () => GetEmployeeUseCase(getIt<EmployeesRepository>()),
  );
  getIt.registerFactory<EmployeeListCubit>(
    () => EmployeeListCubit(getIt<GetEmployeesUseCase>()),
  );
  getIt.registerFactory<EmployeeDetailsCubit>(
    () => EmployeeDetailsCubit(getIt<GetEmployeeUseCase>()),
  );
}
