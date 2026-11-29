import 'package:orbit/core/utils/download_cancel_token.dart';

/// What a document download needs: which document, an optional name to fall
/// back on, and the hooks for progress and cancellation.
final class DownloadDocumentParams {
  const DownloadDocumentParams({
    required this.documentId,
    this.documentName,
    this.onProgress,
    this.cancelToken,
  });

  final int documentId;

  /// Used as the file name when the server does not send one.
  final String? documentName;
  final DownloadProgressCallback? onProgress;
  final DownloadCancelToken? cancelToken;
}
