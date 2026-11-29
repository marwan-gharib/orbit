import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/presentation/view_models/skill_category_view_model.dart';

/// Turns a [SkillCategoryEntity] into the [SkillCategoryViewModel] shown.
abstract final class SkillCategoryViewMapper {
  static SkillCategoryViewModel map(SkillCategoryEntity category) {
    final description = category.description.trim();
    return SkillCategoryViewModel(
      id: category.id,
      name: category.name,
      description: description.isEmpty ? null : description,
    );
  }
}
