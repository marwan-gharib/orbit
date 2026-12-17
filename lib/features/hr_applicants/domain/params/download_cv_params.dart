import 'package:orbit/core/utils/download_cancel_token.dart';

final class DownloadCvParams {
  const DownloadCvParams({
    required this.applicantId,
    this.onProgress,
    this.cancelToken,
  });

  final int applicantId;
  final DownloadProgressCallback? onProgress;
  final DownloadCancelToken? cancelToken;
}
