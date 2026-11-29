import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/download_document_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/get_documents_params.dart';

abstract interface class DocumentsRepository {
  Future<ApiResult<PagedResult<DocumentEntity>>> getDocuments(
    GetDocumentsParams params,
  );

  Future<ApiResult<DocumentEntity>> getDocument(int documentId);

  /// Saves the document's file on the device, reporting progress through the
  /// params. A cancelled download fails with a `CancelledFailure`.
  Future<ApiResult<DownloadedDocumentEntity>> downloadDocument(
    DownloadDocumentParams params,
  );
}
