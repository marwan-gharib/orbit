import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/services/file_opener_service.dart';
import 'package:orbit/features/hr_applicants/domain/entities/downloaded_cv_entity.dart';

sealed class CvDownloadState extends Equatable {
  const CvDownloadState();

  @override
  List<Object?> get props => const [];
}

final class CvDownloadInitial extends CvDownloadState {
  const CvDownloadInitial();
}

/// [total] is 0 or less when the server did not send the size.
final class CvDownloadLoading extends CvDownloadState {
  const CvDownloadLoading({
    required this.applicantId,
    this.received = 0,
    this.total = 0,
  });

  final int applicantId;
  final int received;
  final int total;

  double? get progress => total > 0 ? (received / total).clamp(0.0, 1.0) : null;

  @override
  List<Object?> get props => [applicantId, received, total];
}

/// The file is on the device. [openOutcome] and [shareFailed] report the last
/// open or share attempt; [attempt] makes a repeated failure a new state.
final class CvDownloadSuccess extends CvDownloadState {
  const CvDownloadSuccess(
    this.file, {
    this.openOutcome,
    this.shareFailed = false,
    this.attempt = 0,
  });

  final DownloadedCvEntity file;
  final FileOpenOutcome? openOutcome;
  final bool shareFailed;
  final int attempt;

  @override
  List<Object?> get props => [file, openOutcome, shareFailed, attempt];
}

final class CvDownloadError extends CvDownloadState {
  const CvDownloadError({required this.applicantId, required this.failure});

  final int applicantId;
  final Failure failure;

  @override
  List<Object?> get props => [applicantId, failure];
}
