import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_employee_documents/data/datasources/remote/documents_remote_data_source.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/download_document_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/get_documents_params.dart';
import 'package:orbit/features/hr_employee_documents/domain/repositories/documents_repository.dart';

class DocumentsRepositoryImpl implements DocumentsRepository {
  const DocumentsRepositoryImpl(this._remote);

  final DocumentsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<DocumentEntity>>> getDocuments(
    GetDocumentsParams params,
  ) async {
    try {
      final page = await _remote.getDocuments(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<DocumentEntity>> getDocument(int documentId) async {
    try {
      final model = await _remote.getDocument(documentId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<DownloadedDocumentEntity>> downloadDocument(
    DownloadDocumentParams params,
  ) async {
    try {
      final model = await _remote.downloadDocument(params);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
