import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/employee_skills_filter.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/get_employee_skills_params.dart';
import 'package:orbit/features/hr_employee_skills/domain/usecases/get_employee_skills_usecase.dart';

/// Paginated employee skills list with filters (no search, so a Cubit
/// is enough: STATE-1). Paging, filtering and refresh live in the base class.
final class EmployeeSkillListCubit
    extends PagedListCubit<EmployeeSkillEntity, EmployeeSkillsFilter> {
  EmployeeSkillListCubit(this._getEmployeeSkills)
    : super(
        initialFilter: const EmployeeSkillsFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetEmployeeSkillsUseCase _getEmployeeSkills;

  @override
  Future<ApiResult<PagedResult<EmployeeSkillEntity>>> fetchPage({
    required EmployeeSkillsFilter filter,
    required int page,
    required int pageSize,
  }) => _getEmployeeSkills(
    GetEmployeeSkillsParams(filter: filter, page: page, pageSize: pageSize),
  );
}
