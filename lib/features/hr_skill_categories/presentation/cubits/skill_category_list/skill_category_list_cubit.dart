import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/skill_categories_filter.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/get_skill_categories_params.dart';
import 'package:orbit/features/hr_skill_categories/domain/usecases/get_skill_categories_usecase.dart';

/// Paginated skill categories list with filters (no search, so a Cubit
/// is enough: STATE-1). Paging, filtering and refresh live in the base class.
final class SkillCategoryListCubit
    extends PagedListCubit<SkillCategoryEntity, SkillCategoriesFilter> {
  SkillCategoryListCubit(this._getSkillCategories)
    : super(
        initialFilter: const SkillCategoriesFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetSkillCategoriesUseCase _getSkillCategories;

  @override
  Future<ApiResult<PagedResult<SkillCategoryEntity>>> fetchPage({
    required SkillCategoriesFilter filter,
    required int page,
    required int pageSize,
  }) => _getSkillCategories(
    GetSkillCategoriesParams(filter: filter, page: page, pageSize: pageSize),
  );
}
