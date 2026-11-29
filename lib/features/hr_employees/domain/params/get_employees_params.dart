import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';

/// One page request for the Employees list: the active filter plus the page.
final class GetEmployeesParams {
  const GetEmployeesParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final EmployeesFilter filter;
  final int page;
  final int pageSize;
}
