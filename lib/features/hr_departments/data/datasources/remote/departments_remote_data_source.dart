import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_departments/data/models/department_model.dart';
import 'package:orbit/features/hr_departments/domain/params/get_departments_params.dart';

class DepartmentsRemoteDataSource {
  const DepartmentsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<DepartmentModel>> getDepartments(
    GetDepartmentsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrDepartments,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.departmentIdKey: filter.departmentId,
        HrOrgApiKeys.departmentNameKey: filter.name,
        HrOrgApiKeys.parentDepartmentIdKey: filter.parentId,
        HrApiKeys.managerIdKey: filter.managerId,
        HrOrgApiKeys.activeKey: filter.isActive,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: DepartmentModel.fromJson,
    );
  }
}
