import 'package:equatable/equatable.dart';

/// A document that was saved on the device.
final class DownloadedDocumentEntity extends Equatable {
  const DownloadedDocumentEntity({
    required this.documentId,
    required this.filePath,
    required this.fileName,
    this.mimeType,
  });

  final int documentId;

  /// Absolute path of the saved file, inside the app's private documents
  /// folder (opening or sharing it is up to the screen that asked).
  final String filePath;
  final String fileName;
  final String? mimeType;

  @override
  List<Object?> get props => [documentId, filePath, fileName, mimeType];
}
