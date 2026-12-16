import 'package:equatable/equatable.dart';

import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_employee_documents/domain/entities/downloaded_document_entity.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_file_problem.dart';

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

/// The file is on the device. [problem] reports a failed open or share
/// attempt; [attempt] counts the attempts so that repeating the same failure
/// still produces a new state.
final class DocumentDownloadSuccess extends DocumentDownloadState {
  const DocumentDownloadSuccess(this.file, {this.problem, this.attempt = 0});

  final DownloadedDocumentEntity file;
  final DocumentFileProblem? problem;
  final int attempt;

  @override
  List<Object?> get props => [file, problem, attempt];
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
