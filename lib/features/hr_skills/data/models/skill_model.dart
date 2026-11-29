import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';

/// Wire shape of one Skill (read-only endpoint, so no `toJson`).
final class SkillModel {
  const SkillModel({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.name,
  });

  final int id;
  final int categoryId;
  final String categoryName;
  final String name;

  factory SkillModel.fromJson(Map<String, dynamic> json) => SkillModel(
    id: JsonReader.requiredInt(json, HrApiKeys.skillIdKey),
    categoryId: JsonReader.requiredInt(json, HrApiKeys.skillCategoryIdKey),
    categoryName: JsonReader.requiredString(
      json,
      HrApiKeys.skillCategoryNameKey,
    ),
    name: JsonReader.requiredString(json, ApiKeys.nameKey),
  );

  SkillEntity toEntity() => SkillEntity(
    id: id,
    categoryId: categoryId,
    categoryName: categoryName,
    name: name,
  );
}
