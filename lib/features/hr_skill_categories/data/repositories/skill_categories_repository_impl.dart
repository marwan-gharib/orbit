import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_skill_categories/data/datasources/remote/skill_categories_remote_data_source.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/get_skill_categories_params.dart';
import 'package:orbit/features/hr_skill_categories/domain/repositories/skill_categories_repository.dart';

class SkillCategoriesRepositoryImpl implements SkillCategoriesRepository {
  const SkillCategoriesRepositoryImpl(this._remote);

  final SkillCategoriesRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<SkillCategoryEntity>>> getSkillCategories(
    GetSkillCategoriesParams params,
  ) async {
    try {
      final page = await _remote.getSkillCategories(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
