import 'package:orbit/features/hr_employee_skills/domain/params/employee_skills_filter.dart';

/// One page request for the EmployeeSkills list: the active filter plus the page.
final class GetEmployeeSkillsParams {
  const GetEmployeeSkillsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final EmployeeSkillsFilter filter;
  final int page;
  final int pageSize;
}
