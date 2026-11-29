/// Where the app keeps files on the device. Features ask this service for a
/// path instead of touching the platform's storage packages (ARCH-5), and
/// tests can substitute a fake.
abstract interface class AppDirectories {
  /// Absolute path of [fileName] inside the app-specific documents folder,
  /// under the nested folders [directory] (created on demand). The folder is
  /// private to the app, so no storage permission is needed.
  Future<String> filePath({
    required List<String> directory,
    required String fileName,
  });
}
