import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';

/// Result of a download: built by the data source from the saved file, not
/// parsed from JSON (the endpoint returns the file itself).
final class DownloadedDocumentModel {
  const DownloadedDocumentModel({
    required this.documentId,
    required this.filePath,
    required this.fileName,
    this.mimeType,
  });

  final int documentId;
  final String filePath;
  final String fileName;
  final String? mimeType;

  DownloadedDocumentEntity toEntity() => DownloadedDocumentEntity(
    documentId: documentId,
    filePath: filePath,
    fileName: fileName,
    mimeType: mimeType,
  );
}
