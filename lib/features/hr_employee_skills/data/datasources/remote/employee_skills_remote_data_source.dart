import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/get_employee_skills_params.dart';
import 'package:orbit/features/hr_employee_skills/data/models/employee_skill_model.dart';
import 'package:orbit/features/hr_employee_skills/data/models/employee_skill_wire.dart';

class EmployeeSkillsRemoteDataSource {
  const EmployeeSkillsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<EmployeeSkillModel>> getEmployeeSkills(
    GetEmployeeSkillsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrEmployeeSkills,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.employeeSkillIdKey: filter.employeeSkillId,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrApiKeys.skillIdKey: filter.skillId,
        HrApiKeys.levelKey: EmployeeSkillWire.levelToWire(filter.level),
        HrApiKeys.yearsExperienceKey: filter.yearsExperience,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: EmployeeSkillModel.fromJson,
    );
  }
}
