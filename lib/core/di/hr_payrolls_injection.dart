import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/features/hr_payrolls/data/datasources/remote/payrolls_remote_data_source.dart';
import 'package:orbit/features/hr_payrolls/data/repositories/payrolls_repository_impl.dart';
import 'package:orbit/features/hr_payrolls/domain/repositories/payrolls_repository.dart';
import 'package:orbit/features/hr_payrolls/domain/usecases/get_payroll_usecase.dart';
import 'package:orbit/features/hr_payrolls/domain/usecases/get_payrolls_usecase.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_details/payroll_details_cubit.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_list/payroll_list_cubit.dart';

/// Registers the hr_payrolls feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrPayrollsModule(GetIt getIt) async {
  getIt.registerLazySingleton<PayrollsRemoteDataSource>(
    () => PayrollsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<PayrollsRepository>(
    () => PayrollsRepositoryImpl(getIt<PayrollsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetPayrollsUseCase>(
    () => GetPayrollsUseCase(
      getIt<PayrollsRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerLazySingleton<GetPayrollUseCase>(
    () => GetPayrollUseCase(
      getIt<PayrollsRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerFactory<PayrollListCubit>(
    () => PayrollListCubit(getIt<GetPayrollsUseCase>()),
  );
  getIt.registerFactory<PayrollDetailsCubit>(
    () => PayrollDetailsCubit(getIt<GetPayrollUseCase>()),
  );
}
