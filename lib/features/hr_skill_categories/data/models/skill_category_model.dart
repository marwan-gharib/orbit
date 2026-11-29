import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';

/// Wire shape of one SkillCategory (read-only endpoint, so no `toJson`).
final class SkillCategoryModel {
  const SkillCategoryModel({
    required this.id,
    required this.name,
    required this.description,
  });

  final int id;
  final String name;
  final String description;

  factory SkillCategoryModel.fromJson(Map<String, dynamic> json) =>
      SkillCategoryModel(
        id: JsonReader.requiredInt(json, HrApiKeys.skillCategoryIdKey),
        name: JsonReader.requiredString(json, ApiKeys.nameKey),
        description: JsonReader.stringOrEmpty(json, ApiKeys.descriptionKey),
      );

  SkillCategoryEntity toEntity() =>
      SkillCategoryEntity(id: id, name: name, description: description);
}
