import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';
import 'package:orbit/features/hr_departments/domain/params/departments_filter.dart';
import 'package:orbit/features/hr_departments/domain/params/get_departments_params.dart';
import 'package:orbit/features/hr_departments/domain/usecases/get_departments_usecase.dart';

/// Paginated list with filters only, so a Cubit is enough
/// (STATE-1).
final class DepartmentListCubit
    extends PagedListCubit<DepartmentEntity, DepartmentsFilter> {
  DepartmentListCubit(this._getDepartments)
    : super(
        initialFilter: const DepartmentsFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetDepartmentsUseCase _getDepartments;

  @override
  Future<ApiResult<PagedResult<DepartmentEntity>>> fetchPage({
    required DepartmentsFilter filter,
    required int page,
    required int pageSize,
  }) => _getDepartments(
    GetDepartmentsParams(filter: filter, page: page, pageSize: pageSize),
  );
}
