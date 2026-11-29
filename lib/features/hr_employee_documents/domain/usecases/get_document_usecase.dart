import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/repositories/documents_repository.dart';

class GetDocumentUseCase {
  const GetDocumentUseCase(this._repository);

  final DocumentsRepository _repository;

  Future<ApiResult<DocumentEntity>> call(int documentId) =>
      _repository.getDocument(documentId);
}
