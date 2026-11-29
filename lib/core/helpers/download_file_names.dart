import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/constants/mime_types.dart';

/// Turns the server's file-name hints into a name that is safe to create on
/// the device.
abstract final class DownloadFileNames {
  static final RegExp _extendedName = RegExp(
    r"filename\*\s*=\s*([^']*)'[^']*'([^;]+)",
    caseSensitive: false,
  );
  static final RegExp _quotedName = RegExp(
    r'filename\s*=\s*"((?:[^"\\]|\\.)*)"',
    caseSensitive: false,
  );
  static final RegExp _plainName = RegExp(
    r'filename\s*=\s*([^;]+)',
    caseSensitive: false,
  );
  static final RegExp _separators = RegExp(r'[\\/]');
  static final RegExp _forbidden = RegExp(r'[\x00-\x1F\x7F<>:"|?*]');
  static final RegExp _spaces = RegExp(r'\s+');
  static final RegExp _edgeDotsAndSpaces = RegExp(r'^\.+|[. ]+$');
  static final RegExp _escapedChar = RegExp(r'\\(.)');

  /// The file name in a `Content-Disposition` value, or `null`.
  ///
  /// The RFC 5987 form (`filename*=UTF-8''...`, percent-encoded) wins over
  /// the plain one; quoted names keep their spaces.
  static String? fromContentDisposition(String? header) {
    if (header == null || header.trim().isEmpty) return null;
    final extended = _extendedName.firstMatch(header);
    if (extended != null) {
      final decoded = _decode(extended.group(2)!.trim(), extended.group(1));
      if (decoded != null && decoded.trim().isNotEmpty) return decoded;
    }
    final quoted = _quotedName.firstMatch(header);
    if (quoted != null) {
      return quoted
          .group(1)!
          .replaceAllMapped(_escapedChar, (match) => match.group(1)!);
    }
    final plain = _plainName.firstMatch(header);
    return plain?.group(1)?.trim();
  }

  /// The bare MIME type of a `Content-Type` value (parameters dropped,
  /// lower-cased), or `null`.
  static String? mimeTypeOf(String? contentType) {
    final bare = contentType?.split(';').first.trim().toLowerCase();
    return bare == null || bare.isEmpty ? null : bare;
  }

  /// A name that cannot escape its folder or break the file system: only the
  /// last path segment survives, forbidden characters and edge dots/spaces
  /// are removed, and the length is capped while the extension is kept.
  /// Returns an empty string when nothing usable is left.
  static String sanitize(String raw) {
    var name = raw.split(_separators).last;
    name = name.replaceAll(_forbidden, '').replaceAll(_spaces, ' ').trim();
    name = name.replaceAll(_edgeDotsAndSpaces, '');
    if (name.length > AppConsts.downloadMaxFileNameLength) {
      final dot = name.lastIndexOf('.');
      final extension = dot > 0 ? name.substring(dot) : '';
      final room = AppConsts.downloadMaxFileNameLength - extension.length;
      name = room > 0
          ? '${name.substring(0, room)}$extension'
          : name.substring(0, AppConsts.downloadMaxFileNameLength);
    }
    return name;
  }

  /// Appends the extension that matches [mimeType] when [name] has none.
  static String ensureExtension(String name, String? mimeType) {
    if (name.lastIndexOf('.') > 0) return name;
    final extension = MimeTypes.extensions[mimeType];
    return extension == null ? name : '$name.$extension';
  }

  static String? _decode(String value, String? charset) {
    try {
      if (charset != null && charset.toLowerCase().contains('8859')) {
        final bytes = <int>[];
        for (var i = 0; i < value.length; i++) {
          if (value[i] == '%' && i + 2 < value.length) {
            final code = int.tryParse(value.substring(i + 1, i + 3), radix: 16);
            if (code != null) {
              bytes.add(code);
              i += 2;
              continue;
            }
          }
          bytes.add(value.codeUnitAt(i));
        }
        return String.fromCharCodes(bytes);
      }
      return Uri.decodeComponent(value);
    } on FormatException {
      return null;
    }
  }
}
