import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/features/hr_employee_skills/data/datasources/remote/employee_skills_remote_data_source.dart';
import 'package:orbit/features/hr_employee_skills/data/repositories/employee_skills_repository_impl.dart';
import 'package:orbit/features/hr_employee_skills/domain/repositories/employee_skills_repository.dart';
import 'package:orbit/features/hr_employee_skills/domain/usecases/get_employee_skills_usecase.dart';
import 'package:orbit/features/hr_employee_skills/presentation/cubits/employee_skill_list/employee_skill_list_cubit.dart';

/// Registers the hr_employee_skills feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrEmployeeSkillsModule(GetIt getIt) async {
  getIt.registerLazySingleton<EmployeeSkillsRemoteDataSource>(
    () => EmployeeSkillsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<EmployeeSkillsRepository>(
    () => EmployeeSkillsRepositoryImpl(getIt<EmployeeSkillsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetEmployeeSkillsUseCase>(
    () => GetEmployeeSkillsUseCase(
      getIt<EmployeeSkillsRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerFactory<EmployeeSkillListCubit>(
    () => EmployeeSkillListCubit(getIt<GetEmployeeSkillsUseCase>()),
  );
}
