import 'package:get_it/get_it.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/services/app_directories.dart';
import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/core/services/file_share_service.dart';
import 'package:orbit/features/hr_employee_documents/data/datasources/remote/documents_remote_data_source.dart';
import 'package:orbit/features/hr_employee_documents/data/repositories/documents_repository_impl.dart';
import 'package:orbit/features/hr_employee_documents/domain/repositories/documents_repository.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/download_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/open_downloaded_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/share_downloaded_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/get_document_usecase.dart';
import 'package:orbit/features/hr_employee_documents/domain/usecases/get_documents_usecase.dart';
import 'package:orbit/features/hr_employee_documents/presentation/blocs/document_list/document_list_bloc.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_details/document_details_cubit.dart';

/// Registers the hr_employee_documents feature dependencies (DI-5), in dependency order:
/// datasource → repository → use cases → holders.
Future<void> initHrEmployeeDocumentsModule(GetIt getIt) async {
  getIt.registerLazySingleton<DocumentsRemoteDataSource>(
    () => DocumentsRemoteDataSource(
      getIt<BaseApiClient>(),
      getIt<AppDirectories>(),
    ),
  );
  getIt.registerLazySingleton<DocumentsRepository>(
    () => DocumentsRepositoryImpl(getIt<DocumentsRemoteDataSource>()),
  );
  getIt.registerLazySingleton<GetDocumentsUseCase>(
    () => GetDocumentsUseCase(getIt<DocumentsRepository>()),
  );
  getIt.registerLazySingleton<GetDocumentUseCase>(
    () => GetDocumentUseCase(getIt<DocumentsRepository>()),
  );
  getIt.registerFactory<DocumentListBloc>(
    () => DocumentListBloc(getIt<GetDocumentsUseCase>()),
  );
  getIt.registerFactory<DocumentDetailsCubit>(
    () => DocumentDetailsCubit(getIt<GetDocumentUseCase>()),
  );
  getIt.registerLazySingleton<DownloadDocumentUseCase>(
    () => DownloadDocumentUseCase(getIt<DocumentsRepository>()),
  );
  getIt.registerLazySingleton<OpenDownloadedDocumentUseCase>(
    () => OpenDownloadedDocumentUseCase(getIt<FileOpenerService>()),
  );
  getIt.registerLazySingleton<ShareDownloadedDocumentUseCase>(
    () => ShareDownloadedDocumentUseCase(getIt<FileShareService>()),
  );
  getIt.registerFactory<DocumentDownloadCubit>(
    () => DocumentDownloadCubit(
      getIt<DownloadDocumentUseCase>(),
      getIt<OpenDownloadedDocumentUseCase>(),
      getIt<ShareDownloadedDocumentUseCase>(),
    ),
  );
}
