/// What happened when a file was handed to another app to open.
enum FileOpenOutcome {
  opened,
  noAppToOpen,
  fileNotFound,
  permissionDenied,
  failed,
}

/// Opens a file saved on the device with the app the system picks. Features
/// call this abstraction instead of the `open_filex` package (ARCH-5).
abstract interface class FileOpenerService {
  Future<FileOpenOutcome> open(String path, {String? mimeType});
}
