import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/get_skills_params.dart';

abstract interface class SkillsRepository {
  Future<ApiResult<PagedResult<SkillEntity>>> getSkills(GetSkillsParams params);
}
