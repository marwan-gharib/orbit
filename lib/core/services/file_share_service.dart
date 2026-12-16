/// Offers a file saved on the device to the system share sheet (which also
/// lets the user save it to Files or Drive). Features call this abstraction
/// instead of the `share_plus` package (ARCH-5).
abstract interface class FileShareService {
  /// `true` when the share sheet was shown (whatever the user then chose),
  /// `false` when it could not be opened.
  Future<bool> share(String path, {String? mimeType, String? subject});
}
