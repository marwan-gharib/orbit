import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/presentation/view_models/skill_view_model.dart';

/// Turns a [SkillEntity] into the [SkillViewModel] shown.
abstract final class SkillViewMapper {
  static SkillViewModel map(SkillEntity skill, Translations t) {
    final category = skill.categoryName.trim();
    return SkillViewModel(
      id: skill.id,
      name: skill.name,
      categoryName: category.isEmpty ? t.hr.common.unknown : category,
    );
  }
}
