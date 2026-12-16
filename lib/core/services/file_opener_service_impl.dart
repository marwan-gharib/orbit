import 'package:open_filex/open_filex.dart';

import 'package:orbit/core/services/file_opener_service.dart';

/// [FileOpenerService] backed by `open_filex`: the only importer of the
/// package.
final class FileOpenerServiceImpl implements FileOpenerService {
  const FileOpenerServiceImpl();

  @override
  Future<FileOpenOutcome> open(String path, {String? mimeType}) async {
    try {
      final result = await OpenFilex.open(path, type: mimeType);
      return switch (result.type) {
        ResultType.done => FileOpenOutcome.opened,
        ResultType.noAppToOpen => FileOpenOutcome.noAppToOpen,
        ResultType.fileNotFound => FileOpenOutcome.fileNotFound,
        ResultType.permissionDenied => FileOpenOutcome.permissionDenied,
        ResultType.error => FileOpenOutcome.failed,
      };
    } on Object {
      return FileOpenOutcome.failed;
    }
  }
}
