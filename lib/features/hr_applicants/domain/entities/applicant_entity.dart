import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_enums.dart';

/// A candidate applying to a recruitment job. Contact details are personal
/// data. [hasCv] says whether a CV can be downloaded.
final class ApplicantEntity extends Equatable {
  const ApplicantEntity({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.stage,
    this.interviewDate,
    this.hiredEmployeeId,
    this.hiredEmployeeCode,
    required this.notes,
    required this.createdAt,
    this.cvDownloadUrl,
  });

  final int id;
  final int jobId;
  final String jobTitle;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final ApplicantStage stage;
  final DateTime? interviewDate;
  final int? hiredEmployeeId;
  final String? hiredEmployeeCode;
  final String notes;
  final DateTime createdAt;
  final String? cvDownloadUrl;

  String get fullName => '$firstName $lastName'.trim();

  bool get hasCv => cvDownloadUrl?.isNotEmpty ?? false;

  @override
  List<Object?> get props => [
    id,
    jobId,
    jobTitle,
    firstName,
    lastName,
    email,
    phone,
    stage,
    interviewDate,
    hiredEmployeeId,
    hiredEmployeeCode,
    notes,
    createdAt,
    cvDownloadUrl,
  ];
}
