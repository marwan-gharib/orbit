import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/get_skill_categories_params.dart';

abstract interface class SkillCategoriesRepository {
  Future<ApiResult<PagedResult<SkillCategoryEntity>>> getSkillCategories(
    GetSkillCategoriesParams params,
  );
}
