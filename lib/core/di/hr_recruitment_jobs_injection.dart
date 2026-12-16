import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_recruitment_jobs/data/datasources/remote/recruitment_jobs_remote_data_source.dart';
import 'package:orbit/features/hr_recruitment_jobs/data/repositories/recruitment_jobs_repository_impl.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/repositories/recruitment_jobs_repository.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/usecases/get_recruitment_jobs_usecase.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/blocs/recruitment_job_list/recruitment_job_list_bloc.dart';

/// Registers the hr_recruitment_jobs feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrRecruitmentJobsModule(GetIt getIt) async {
  getIt.registerLazySingleton<RecruitmentJobsRemoteDataSource>(
    () => RecruitmentJobsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<RecruitmentJobsRepository>(
    () =>
        RecruitmentJobsRepositoryImpl(getIt<RecruitmentJobsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetRecruitmentJobsUseCase>(
    () => GetRecruitmentJobsUseCase(getIt<RecruitmentJobsRepository>()),
  );
  getIt.registerFactory<RecruitmentJobListBloc>(
    () => RecruitmentJobListBloc(getIt<GetRecruitmentJobsUseCase>()),
  );
}
