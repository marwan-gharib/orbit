import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';

/// One page request: the active filter plus the page.
final class GetLeaveRequestsParams {
  const GetLeaveRequestsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final LeaveRequestsFilter filter;
  final int page;
  final int pageSize;
}
