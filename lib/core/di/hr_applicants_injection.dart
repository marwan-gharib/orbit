import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/app_directories.dart';
import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/core/services/file_share_service.dart';
import 'package:orbit/features/hr_applicants/data/datasources/remote/applicant_cv_remote_data_source.dart';
import 'package:orbit/features/hr_applicants/data/datasources/remote/applicants_remote_data_source.dart';
import 'package:orbit/features/hr_applicants/data/repositories/applicant_cv_repository_impl.dart';
import 'package:orbit/features/hr_applicants/data/repositories/applicants_repository_impl.dart';
import 'package:orbit/features/hr_applicants/domain/repositories/applicant_cv_repository.dart';
import 'package:orbit/features/hr_applicants/domain/repositories/applicants_repository.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/download_cv_usecase.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/get_applicants_usecase.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/open_cv_usecase.dart';
import 'package:orbit/features/hr_applicants/domain/usecases/share_cv_usecase.dart';
import 'package:orbit/features/hr_applicants/presentation/blocs/applicant_list/applicant_list_bloc.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_cubit.dart';

/// Registers the hr_applicants feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrApplicantsModule(GetIt getIt) async {
  getIt.registerLazySingleton<ApplicantsRemoteDataSource>(
    () => ApplicantsRemoteDataSource(getIt<BaseApiClient>()),
  );
  getIt.registerLazySingleton<ApplicantCvRemoteDataSource>(
    () => ApplicantCvRemoteDataSource(
      getIt<BaseApiClient>(),
      getIt<AppDirectories>(),
    ),
  );
  getIt.registerLazySingleton<ApplicantsRepository>(
    () => ApplicantsRepositoryImpl(getIt<ApplicantsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<ApplicantCvRepository>(
    () => ApplicantCvRepositoryImpl(getIt<ApplicantCvRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetApplicantsUseCase>(
    () => GetApplicantsUseCase(getIt<ApplicantsRepository>()),
  );
  getIt.registerLazySingleton<DownloadCvUseCase>(
    () => DownloadCvUseCase(getIt<ApplicantCvRepository>()),
  );
  getIt.registerLazySingleton<OpenCvUseCase>(
    () => OpenCvUseCase(getIt<FileOpenerService>()),
  );
  getIt.registerLazySingleton<ShareCvUseCase>(
    () => ShareCvUseCase(getIt<FileShareService>()),
  );
  getIt.registerFactory<ApplicantListBloc>(
    () => ApplicantListBloc(getIt<GetApplicantsUseCase>()),
  );
  getIt.registerFactory<CvDownloadCubit>(
    () => CvDownloadCubit(
      getIt<DownloadCvUseCase>(),
      getIt<OpenCvUseCase>(),
      getIt<ShareCvUseCase>(),
    ),
  );
}
