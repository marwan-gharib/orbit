import 'package:orbit/features/hr_skill_categories/domain/params/skill_categories_filter.dart';

/// One page request for the SkillCategories list: the active filter plus the page.
final class GetSkillCategoriesParams {
  const GetSkillCategoriesParams({
    required this.filter,
    required this.page,
    required this.pageSize,
  });

  final SkillCategoriesFilter filter;
  final int page;
  final int pageSize;
}
