import 'dart:async';

/// Reports how many bytes of a download have arrived. [total] is `-1` when the
/// server did not send a content length.
typedef DownloadProgressCallback = void Function(int received, int total);

/// Lets a caller cancel a running download without knowing which HTTP client
/// performs it; the network implementation listens to [whenCancelled].
final class DownloadCancelToken {
  final Completer<void> _cancelled = Completer<void>();

  bool get isCancelled => _cancelled.isCompleted;

  /// Completes when [cancel] is called; never completes with an error.
  Future<void> get whenCancelled => _cancelled.future;

  void cancel() {
    if (!_cancelled.isCompleted) _cancelled.complete();
  }
}
