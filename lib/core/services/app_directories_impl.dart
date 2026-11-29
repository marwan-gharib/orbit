import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'package:orbit/core/services/app_directories.dart';

/// [AppDirectories] backed by `path_provider`: the only importer of the
/// package.
final class AppDirectoriesImpl implements AppDirectories {
  const AppDirectoriesImpl();

  @override
  Future<String> filePath({
    required List<String> directory,
    required String fileName,
  }) async {
    final root = await getApplicationDocumentsDirectory();
    final separator = Platform.pathSeparator;
    final folder = Directory([root.path, ...directory].join(separator));
    await folder.create(recursive: true);
    return '${folder.path}$separator$fileName';
  }
}
