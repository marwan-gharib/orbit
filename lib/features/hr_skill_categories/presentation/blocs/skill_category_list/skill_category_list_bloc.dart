import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/get_skill_categories_params.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/skill_categories_filter.dart';
import 'package:orbit/features/hr_skill_categories/domain/usecases/get_skill_categories_usecase.dart';

/// Paginated skill categories list with search-as-you-type, so it is a Bloc
/// (STATE-1: the search is debounced). Paging, filtering, search and refresh
/// live in the base class.
final class SkillCategoryListBloc
    extends PagedListBloc<SkillCategoryEntity, SkillCategoriesFilter> {
  SkillCategoryListBloc(this._getSkillCategories)
    : super(
        initialFilter: const SkillCategoriesFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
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

  @override
  SkillCategoriesFilter withSearch(
    SkillCategoriesFilter filter,
    String query,
  ) => filter.withSearch(query);
}
