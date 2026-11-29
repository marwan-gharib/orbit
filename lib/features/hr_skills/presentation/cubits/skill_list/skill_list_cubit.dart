import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';
import 'package:orbit/features/hr_skills/domain/params/get_skills_params.dart';
import 'package:orbit/features/hr_skills/domain/usecases/get_skills_usecase.dart';

/// Paginated skills list with filters (no search, so a Cubit
/// is enough: STATE-1). Paging, filtering and refresh live in the base class.
final class SkillListCubit extends PagedListCubit<SkillEntity, SkillsFilter> {
  SkillListCubit(this._getSkills)
    : super(
        initialFilter: const SkillsFilter(),
        pageSize: AppConsts.hrListPageSize,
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
}
