import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_cubit.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';
import 'package:orbit/features/hr_employees/domain/params/get_employees_params.dart';
import 'package:orbit/features/hr_employees/domain/usecases/get_employees_usecase.dart';

/// Paginated employees list with filters (no search, so a Cubit
/// is enough: STATE-1). Paging, filtering and refresh live in the base class.
final class EmployeeListCubit
    extends PagedListCubit<EmployeeEntity, EmployeesFilter> {
  EmployeeListCubit(this._getEmployees)
    : super(
        initialFilter: const EmployeesFilter(),
        pageSize: AppConsts.hrListPageSize,
      );

  final GetEmployeesUseCase _getEmployees;

  @override
  Future<ApiResult<PagedResult<EmployeeEntity>>> fetchPage({
    required EmployeesFilter filter,
    required int page,
    required int pageSize,
  }) => _getEmployees(
    GetEmployeesParams(filter: filter, page: page, pageSize: pageSize),
  );
}
