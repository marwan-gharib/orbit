import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';

/// Opens a downloaded document with the app the system picks.
class OpenDownloadedDocumentUseCase {
  const OpenDownloadedDocumentUseCase(this._opener);

  final FileOpenerService _opener;

  Future<FileOpenOutcome> call(DownloadedDocumentEntity file) =>
      _opener.open(file.filePath, mimeType: file.mimeType);
}
