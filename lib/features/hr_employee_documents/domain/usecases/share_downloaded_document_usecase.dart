import 'package:orbit/core/services/file_share_service.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';

/// Offers a downloaded document to the system share sheet; `true` when the
/// sheet was shown.
class ShareDownloadedDocumentUseCase {
  const ShareDownloadedDocumentUseCase(this._sharer);

  final FileShareService _sharer;

  Future<bool> call(DownloadedDocumentEntity file) => _sharer.share(
    file.filePath,
    mimeType: file.mimeType,
    subject: file.fileName,
  );
}
