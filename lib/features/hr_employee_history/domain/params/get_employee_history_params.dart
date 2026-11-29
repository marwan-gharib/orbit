import 'package:orbit/features/hr_employee_history/domain/params/employee_history_filter.dart';

/// One page request for the EmployeeHistory list: the active filter plus the page.
final class GetEmployeeHistoryParams {
  const GetEmployeeHistoryParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final EmployeeHistoryFilter filter;
  final int page;
  final int pageSize;
}
