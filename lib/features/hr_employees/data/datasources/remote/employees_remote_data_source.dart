import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employees/domain/params/get_employees_params.dart';
import 'package:orbit/features/hr_employees/data/models/employee_model.dart';
import 'package:orbit/features/hr_employees/data/models/employee_wire.dart';
import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/errors/exceptions.dart';

class EmployeesRemoteDataSource {
  const EmployeesRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<EmployeeModel>> getEmployees(
    GetEmployeesParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.authEmployees,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        ApiKeys.employeeIdKey: filter.employeeId,
        ApiKeys.firstNameKey: filter.firstName,
        ApiKeys.lastNameKey: filter.lastName,
        HrApiKeys.roleIdKey: filter.roleId,
        ApiKeys.employeeCodeKey: filter.employeeCode,
        ApiKeys.workEmailKey: filter.workEmail,
        ApiKeys.phoneKey: filter.phone,
        HrApiKeys.nationalIdKey: filter.nationalId,
        HrApiKeys.genderKey: EmployeeWire.genderToWire(filter.gender),
        HrApiKeys.employmentStatusKey: EmployeeWire.employmentStatusToWire(
          filter.employmentStatus,
        ),
        HrApiKeys.employmentTypeKey: EmployeeWire.employmentTypeToWire(
          filter.employmentType,
        ),
        HrApiKeys.hireDateKey: QueryParams.date(filter.hireDate),
        HrApiKeys.departmentIdKey: filter.departmentId,
        HrApiKeys.managerIdKey: filter.managerId,
        HrApiKeys.positionIdKey: filter.positionId,
        HrApiKeys.scheduleIdKey: filter.scheduleId,
        HrApiKeys.branchIdKey: filter.branchId,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: EmployeeModel.fromJson,
    );
  }

  /// The directory has no single-item route: one employee is the list
  /// filtered by id, and an empty page means it does not exist.
  Future<EmployeeModel> getEmployee(int employeeId) async {
    final body = await _client.get(
      Endpoints.authEmployees,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: AppConsts.firstPage,
        ApiKeys.pageSizeKey: AppConsts.singleItemPageSize,
        ApiKeys.employeeIdKey: employeeId,
      }),
    );
    final page = PagedEnvelope.parse(
      body,
      page: AppConsts.firstPage,
      itemFromJson: EmployeeModel.fromJson,
    );
    if (page.items.isEmpty) throw const NotFoundException();
    return page.items.first;
  }
}
