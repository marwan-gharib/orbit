import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/get_documents_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/repositories/documents_repository.dart';

class GetDocumentsUseCase {
  const GetDocumentsUseCase(this._repository);

  final DocumentsRepository _repository;

  Future<ApiResult<PagedResult<DocumentEntity>>> call(
    GetDocumentsParams params,
  ) => _repository.getDocuments(params);
}
