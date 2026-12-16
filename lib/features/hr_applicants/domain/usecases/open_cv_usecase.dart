import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';

/// Opens a downloaded CV with the app the system picks.
class OpenCvUseCase {
  const OpenCvUseCase(this._opener);

  final FileOpenerService _opener;

  Future<FileOpenOutcome> call(DownloadedCvEntity file) =>
      _opener.open(file.filePath, mimeType: file.mimeType);
}
