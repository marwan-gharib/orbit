import 'package:orbit/features/hr_departments/domain/params/departments_filter.dart';

/// One page request: the active filter plus the page.
final class GetDepartmentsParams {
  const GetDepartmentsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final DepartmentsFilter filter;
  final int page;
  final int pageSize;
}
