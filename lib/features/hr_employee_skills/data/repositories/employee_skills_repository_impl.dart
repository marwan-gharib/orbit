import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_employee_skills/data/datasources/remote/employee_skills_remote_data_source.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/get_employee_skills_params.dart';
import 'package:orbit/features/hr_employee_skills/domain/repositories/employee_skills_repository.dart';

class EmployeeSkillsRepositoryImpl implements EmployeeSkillsRepository {
  const EmployeeSkillsRepositoryImpl(this._remote);

  final EmployeeSkillsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<EmployeeSkillEntity>>> getEmployeeSkills(
    GetEmployeeSkillsParams params,
  ) async {
    try {
      final page = await _remote.getEmployeeSkills(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
