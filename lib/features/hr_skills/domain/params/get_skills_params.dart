import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';

/// One page request for the Skills list: the active filter plus the page.
final class GetSkillsParams {
  const GetSkillsParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final SkillsFilter filter;
  final int page;
  final int pageSize;
}
