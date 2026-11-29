import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/get_skills_params.dart';
import 'package:orbit/features/hr_skills/domain/repositories/skills_repository.dart';

class GetSkillsUseCase {
  const GetSkillsUseCase(this._repository);

  final SkillsRepository _repository;

  Future<ApiResult<PagedResult<SkillEntity>>> call(GetSkillsParams params) =>
      _repository.getSkills(params);
}
