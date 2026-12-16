import 'package:orbit/core/services/file_share_service.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';

/// Offers a downloaded CV to the share sheet; `true` when it was shown.
class ShareCvUseCase {
  const ShareCvUseCase(this._sharer);

  final FileShareService _sharer;

  Future<bool> call(DownloadedCvEntity file) => _sharer.share(
    file.filePath,
    mimeType: file.mimeType,
    subject: file.fileName,
  );
}
