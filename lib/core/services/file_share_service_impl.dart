import 'package:share_plus/share_plus.dart';

import 'package:orbit/core/services/file_share_service.dart';

/// [FileShareService] backed by `share_plus`: the only importer of the
/// package.
final class FileShareServiceImpl implements FileShareService {
  const FileShareServiceImpl();

  @override
  Future<bool> share(String path, {String? mimeType, String? subject}) async {
    try {
      final result = await SharePlus.instance.share(
        ShareParams(
          files: [XFile(path, mimeType: mimeType)],
          subject: subject,
        ),
      );
      return result.status != ShareResultStatus.unavailable;
    } on Object {
      return false;
    }
  }
}
