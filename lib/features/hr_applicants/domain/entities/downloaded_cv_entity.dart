import 'package:equatable/equatable.dart';

/// An applicant's CV saved on the device (personal data, kept in the app's
/// private documents folder).
final class DownloadedCvEntity extends Equatable {
  const DownloadedCvEntity({
    required this.applicantId,
    required this.filePath,
    required this.fileName,
    this.mimeType,
  });

  final int applicantId;
  final String filePath;
  final String fileName;
  final String? mimeType;

  @override
  List<Object?> get props => [applicantId, filePath, fileName, mimeType];
}
