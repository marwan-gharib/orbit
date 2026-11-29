/// MIME types the HR document download recognizes, with the file extension
/// each one gets when a downloaded file arrives without one (ARCH-10).
abstract final class MimeTypes {
  static const String pdf = 'application/pdf';
  static const String jpeg = 'image/jpeg';
  static const String png = 'image/png';
  static const String plainText = 'text/plain';
  static const String msWord = 'application/msword';
  static const String docx =
      'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
  static const String xlsx =
      'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet';

  /// MIME type → extension (without the dot).
  static const Map<String, String> extensions = {
    pdf: 'pdf',
    jpeg: 'jpg',
    png: 'png',
    plainText: 'txt',
    msWord: 'doc',
    docx: 'docx',
    xlsx: 'xlsx',
  };
}
