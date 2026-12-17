import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_enums.dart';

/// Active filters of the applicants list; an unset field means "no
/// filter on it".
final class ApplicantsFilter extends Equatable {
  const ApplicantsFilter({
    this.search,
    this.jobId,
    this.stage,
    this.hiredEmployeeId,
    this.interviewFrom,
    this.interviewTo,
  });

  final String? search;
  final int? jobId;
  final ApplicantStage? stage;
  final int? hiredEmployeeId;
  final DateTime? interviewFrom;
  final DateTime? interviewTo;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  ApplicantsFilter copyWith({
    String? Function()? search,
    int? Function()? jobId,
    ApplicantStage? Function()? stage,
    int? Function()? hiredEmployeeId,
    DateTime? Function()? interviewFrom,
    DateTime? Function()? interviewTo,
  }) => ApplicantsFilter(
    search: search != null ? search() : this.search,
    jobId: jobId != null ? jobId() : this.jobId,
    stage: stage != null ? stage() : this.stage,
    hiredEmployeeId: hiredEmployeeId != null
        ? hiredEmployeeId()
        : this.hiredEmployeeId,
    interviewFrom: interviewFrom != null ? interviewFrom() : this.interviewFrom,
    interviewTo: interviewTo != null ? interviewTo() : this.interviewTo,
  );

  /// The same filter with [query] as its search text (blank clears it).
  ApplicantsFilter withSearch(String query) {
    final trimmed = query.trim();
    return ApplicantsFilter(
      search: trimmed.isEmpty ? null : trimmed,
      jobId: jobId,
      stage: stage,
      hiredEmployeeId: hiredEmployeeId,
      interviewFrom: interviewFrom,
      interviewTo: interviewTo,
    );
  }

  @override
  List<Object?> get props => [
    search,
    jobId,
    stage,
    hiredEmployeeId,
    interviewFrom,
    interviewTo,
  ];
}
