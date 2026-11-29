import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_skills/data/datasources/remote/skills_remote_data_source.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/get_skills_params.dart';
import 'package:orbit/features/hr_skills/domain/repositories/skills_repository.dart';

class SkillsRepositoryImpl implements SkillsRepository {
  const SkillsRepositoryImpl(this._remote);

  final SkillsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<SkillEntity>>> getSkills(
    GetSkillsParams params,
  ) async {
    try {
      final page = await _remote.getSkills(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
