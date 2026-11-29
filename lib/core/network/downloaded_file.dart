import 'dart:async';

/// Response headers as the client reports them (lower-case names).
typedef DownloadHeaders = Map<String, List<String>>;

/// Chooses where a download is saved once the response headers are known, so
/// the file name can come from `Content-Disposition`. Runs before any file is
/// created.
typedef DownloadPathBuilder = FutureOr<String> Function(
  DownloadHeaders headers,
);

extension DownloadHeadersLookup on DownloadHeaders {
  /// First value of header [name], case-insensitively.
  String? firstValue(String name) {
    final wanted = name.toLowerCase();
    for (final entry in entries) {
      if (entry.key.toLowerCase() == wanted && entry.value.isNotEmpty) {
        return entry.value.first;
      }
    }
    return null;
  }
}

/// A file that was streamed to disk.
final class DownloadedFile {
  const DownloadedFile({required this.path, required this.headers});

  /// Absolute path of the saved file (what the path builder returned).
  final String path;

  /// Response headers of the download.
  final DownloadHeaders headers;
}
