import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/features/hr_departments/data/datasources/remote/departments_remote_data_source.dart';
import 'package:orbit/features/hr_departments/data/repositories/departments_repository_impl.dart';
import 'package:orbit/features/hr_departments/domain/repositories/departments_repository.dart';
import 'package:orbit/features/hr_departments/domain/usecases/get_departments_usecase.dart';
import 'package:orbit/features/hr_departments/presentation/cubits/department_list/department_list_cubit.dart';

/// Registers the hr_departments feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrDepartmentsModule(GetIt getIt) async {
  getIt.registerLazySingleton<DepartmentsRemoteDataSource>(
    () => DepartmentsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<DepartmentsRepository>(
    () => DepartmentsRepositoryImpl(getIt<DepartmentsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetDepartmentsUseCase>(
    () => GetDepartmentsUseCase(
      getIt<DepartmentsRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerFactory<DepartmentListCubit>(
    () => DepartmentListCubit(getIt<GetDepartmentsUseCase>()),
  );
}
