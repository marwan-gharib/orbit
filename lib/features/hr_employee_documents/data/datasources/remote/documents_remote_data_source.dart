import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/constants/http_header_names.dart';
import 'package:orbit/core/helpers/download_file_names.dart';
import 'package:orbit/core/network/downloaded_file.dart';
import 'package:orbit/core/services/app_directories.dart';
import 'package:orbit/features/hr_employee_documents/data/models/downloaded_document_model.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/download_document_params.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/get_documents_params.dart';
import 'package:orbit/features/hr_employee_documents/data/models/document_model.dart';
import 'package:orbit/features/hr_employee_documents/data/models/document_wire.dart';

class DocumentsRemoteDataSource {
  const DocumentsRemoteDataSource(this._client, this._directories);

  final BaseApiClient _client;
  final AppDirectories _directories;

  Future<PagedResult<DocumentModel>> getDocuments(
    GetDocumentsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrDocuments,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrApiKeys.documentTypeKey: DocumentWire.typeToWire(filter.documentType),
        HrApiKeys.uploadedByIdKey: filter.uploadedById,
        HrApiKeys.expiryDateFromKey: QueryParams.date(filter.expiryDateFrom),
        HrApiKeys.expiryDateToKey: QueryParams.date(filter.expiryDateTo),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: DocumentModel.fromJson,
    );
  }

  Future<DocumentModel> getDocument(int documentId) async {
    final body = await _client.get(
      Endpoints.hrDocuments,
      queryParameters: QueryParams.compact({
        HrApiKeys.documentIdKey: documentId,
      }),
    );
    return DocumentModel.fromJson(
      JsonReader.wrapped(body, HrApiKeys.documentRootKey),
    );
  }

  /// Streams the document into the app's private documents folder, in one
  /// sub-folder per document id: two documents with the same name never
  /// collide, and downloading the same document again replaces its file.
  Future<DownloadedDocumentModel> downloadDocument(
    DownloadDocumentParams params,
  ) async {
    var fileName = '';
    final file = await _client.downloadToFile(
      Endpoints.hrDocumentDownload,
      queryParameters: QueryParams.compact({
        HrApiKeys.documentIdKey: params.documentId,
      }),
      savePath: (headers) async {
        fileName = _fileNameFor(params, headers);
        return _directories.filePath(
          directory: [AppConsts.hrDocumentsDirectory, '${params.documentId}'],
          fileName: fileName,
        );
      },
      onProgress: params.onProgress,
      cancelToken: params.cancelToken,
    );
    return DownloadedDocumentModel(
      documentId: params.documentId,
      filePath: file.path,
      fileName: fileName,
      mimeType: DownloadFileNames.mimeTypeOf(
        file.headers.firstValue(HttpHeaderNames.contentType),
      ),
    );
  }

  /// The server's name wins, then the document's own name, then
  /// `document_<id>`; whatever is chosen is made safe and gets an extension
  /// from the content type when it has none.
  String _fileNameFor(DownloadDocumentParams params, DownloadHeaders headers) {
    final mimeType = DownloadFileNames.mimeTypeOf(
      headers.firstValue(HttpHeaderNames.contentType),
    );
    final candidates = [
      DownloadFileNames.fromContentDisposition(
        headers.firstValue(HttpHeaderNames.contentDisposition),
      ),
      params.documentName,
    ];
    for (final candidate in candidates) {
      final name = candidate == null
          ? ''
          : DownloadFileNames.sanitize(candidate);
      if (name.isNotEmpty) {
        return DownloadFileNames.ensureExtension(name, mimeType);
      }
    }
    return DownloadFileNames.ensureExtension(
      '${AppConsts.downloadFallbackFileNamePrefix}${params.documentId}',
      mimeType,
    );
  }
}
