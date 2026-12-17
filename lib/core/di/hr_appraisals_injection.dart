import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/employee_name_provider.dart';
import 'package:orbit/features/hr_appraisals/data/datasources/remote/appraisals_remote_data_source.dart';
import 'package:orbit/features/hr_appraisals/data/repositories/appraisals_repository_impl.dart';
import 'package:orbit/features/hr_appraisals/domain/repositories/appraisals_repository.dart';
import 'package:orbit/features/hr_appraisals/domain/usecases/get_appraisal_usecase.dart';
import 'package:orbit/features/hr_appraisals/domain/usecases/get_appraisals_usecase.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_details/appraisal_details_cubit.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_list/appraisal_list_cubit.dart';

/// Registers the hr_appraisals feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrAppraisalsModule(GetIt getIt) async {
  getIt.registerLazySingleton<AppraisalsRemoteDataSource>(
    () => AppraisalsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<AppraisalsRepository>(
    () => AppraisalsRepositoryImpl(getIt<AppraisalsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetAppraisalsUseCase>(
    () => GetAppraisalsUseCase(
      getIt<AppraisalsRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerLazySingleton<GetAppraisalUseCase>(
    () => GetAppraisalUseCase(
      getIt<AppraisalsRepository>(),
      getIt<EmployeeNameProvider>(),
    ),
  );
  getIt.registerFactory<AppraisalListCubit>(
    () => AppraisalListCubit(getIt<GetAppraisalsUseCase>()),
  );
  getIt.registerFactory<AppraisalDetailsCubit>(
    () => AppraisalDetailsCubit(getIt<GetAppraisalUseCase>()),
  );
}
