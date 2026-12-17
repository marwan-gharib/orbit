import 'package:orbit/features/hr_recruitment_jobs/domain/params/recruitment_jobs_filter.dart';

/// One page request: the active filter plus the page.
final class GetRecruitmentJobsParams {
  const GetRecruitmentJobsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final RecruitmentJobsFilter filter;
  final int page;
  final int pageSize;
}
