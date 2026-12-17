import 'package:orbit/features/hr_work_schedules/domain/params/work_schedules_filter.dart';

/// One page request: the active filter plus the page.
final class GetWorkSchedulesParams {
  const GetWorkSchedulesParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final WorkSchedulesFilter filter;
  final int page;
  final int pageSize;
}
