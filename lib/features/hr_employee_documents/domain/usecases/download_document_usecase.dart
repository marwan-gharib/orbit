import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/download_document_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/repositories/documents_repository.dart';

class DownloadDocumentUseCase {
  const DownloadDocumentUseCase(this._repository);

  final DocumentsRepository _repository;

  Future<ApiResult<DownloadedDocumentEntity>> call(
    DownloadDocumentParams params,
  ) => _repository.downloadDocument(params);
}
