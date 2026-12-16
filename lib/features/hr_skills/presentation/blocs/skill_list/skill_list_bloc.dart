import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_bloc.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/get_skills_params.dart';
import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';
import 'package:orbit/features/hr_skills/domain/usecases/get_skills_usecase.dart';

/// Paginated skills list with search-as-you-type, so it is a Bloc (STATE-1:
/// the search is debounced). Paging, filtering, search and refresh live in
/// the base class.
final class SkillListBloc extends PagedListBloc<SkillEntity, SkillsFilter> {
  SkillListBloc(this._getSkills)
    : super(
        initialFilter: const SkillsFilter(),
        pageSize: AppConsts.hrListPageSize,
        searchDebounce: AppConsts.hrSearchDebounce,
      );

  final GetSkillsUseCase _getSkills;

  @override
  Future<ApiResult<PagedResult<SkillEntity>>> fetchPage({
    required SkillsFilter filter,
    required int page,
    required int pageSize,
  }) => _getSkills(
    GetSkillsParams(filter: filter, page: page, pageSize: pageSize),
  );

  @override
  SkillsFilter withSearch(SkillsFilter filter, String query) =>
      filter.withSearch(query);
}
