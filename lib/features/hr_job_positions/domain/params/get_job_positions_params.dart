import 'package:orbit/features/hr_job_positions/domain/params/job_positions_filter.dart';

/// One page request: the active filter plus the page.
final class GetJobPositionsParams {
  const GetJobPositionsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final JobPositionsFilter filter;
  final int page;
  final int pageSize;
}
