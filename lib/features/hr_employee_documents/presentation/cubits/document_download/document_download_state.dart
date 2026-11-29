import 'package:equatable/equatable.dart';

import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';

/// State of the document download flow (one download at a time).
sealed class DocumentDownloadState extends Equatable {
  const DocumentDownloadState();

  @override
  List<Object?> get props => const [];
}

final class DocumentDownloadInitial extends DocumentDownloadState {
  const DocumentDownloadInitial();
}

/// A download is running for [documentId]. [progress] is `null` until the
/// total size is known, then a fraction between 0 and 1.
final class DocumentDownloadLoading extends DocumentDownloadState {
  const DocumentDownloadLoading({
    required this.documentId,
    this.received = 0,
    this.total = 0,
  });

  final int documentId;
  final int received;

  /// Total bytes, or a value of 0 or less when the server did not say.
  final int total;

  double? get progress => total > 0 ? (received / total).clamp(0.0, 1.0) : null;

  @override
  List<Object?> get props => [documentId, received, total];
}

final class DocumentDownloadSuccess extends DocumentDownloadState {
  const DocumentDownloadSuccess(this.file);

  final DownloadedDocumentEntity file;

  @override
  List<Object?> get props => [file];
}

final class DocumentDownloadError extends DocumentDownloadState {
  const DocumentDownloadError({
    required this.documentId,
    required this.failure,
  });

  final int documentId;
  final Failure failure;

  @override
  List<Object?> get props => [documentId, failure];
}
