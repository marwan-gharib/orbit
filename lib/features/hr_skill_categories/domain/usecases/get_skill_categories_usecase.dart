import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/get_skill_categories_params.dart';
import 'package:orbit/features/hr_skill_categories/domain/repositories/skill_categories_repository.dart';

class GetSkillCategoriesUseCase {
  const GetSkillCategoriesUseCase(this._repository);

  final SkillCategoriesRepository _repository;

  Future<ApiResult<PagedResult<SkillCategoryEntity>>> call(
    GetSkillCategoriesParams params,
  ) => _repository.getSkillCategories(params);
}
