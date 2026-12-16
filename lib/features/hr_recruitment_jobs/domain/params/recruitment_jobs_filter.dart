import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_enums.dart';

/// Active filters of the recruitment jobs list; an unset field means "no
/// filter on it".
final class RecruitmentJobsFilter extends Equatable {
  const RecruitmentJobsFilter({
    this.search,
    this.jobId,
    this.title,
    this.departmentId,
    this.positionId,
    this.recruiterId,
    this.status,
  });

  final String? search;
  final int? jobId;
  final String? title;
  final int? departmentId;
  final int? positionId;
  final int? recruiterId;
  final RecruitmentJobStatus? status;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  RecruitmentJobsFilter copyWith({
    String? Function()? search,
    int? Function()? jobId,
    String? Function()? title,
    int? Function()? departmentId,
    int? Function()? positionId,
    int? Function()? recruiterId,
    RecruitmentJobStatus? Function()? status,
  }) => RecruitmentJobsFilter(
    search: search != null ? search() : this.search,
    jobId: jobId != null ? jobId() : this.jobId,
    title: title != null ? title() : this.title,
    departmentId: departmentId != null ? departmentId() : this.departmentId,
    positionId: positionId != null ? positionId() : this.positionId,
    recruiterId: recruiterId != null ? recruiterId() : this.recruiterId,
    status: status != null ? status() : this.status,
  );

  /// The same filter with [query] as its search text (blank clears it).
  RecruitmentJobsFilter withSearch(String query) {
    final trimmed = query.trim();
    return RecruitmentJobsFilter(
      search: trimmed.isEmpty ? null : trimmed,
      jobId: jobId,
      title: title,
      departmentId: departmentId,
      positionId: positionId,
      recruiterId: recruiterId,
      status: status,
    );
  }

  @override
  List<Object?> get props => [
    search,
    jobId,
    title,
    departmentId,
    positionId,
    recruiterId,
    status,
  ];
}
