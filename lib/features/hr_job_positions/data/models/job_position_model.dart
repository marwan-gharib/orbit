import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';

/// Wire shape of one job position (read-only, so no `toJson`).
final class JobPositionModel {
  const JobPositionModel({
    required this.id,
    required this.title,
    this.departmentId,
    required this.description,
    required this.expectedEmployeeCount,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final int? departmentId;
  final String description;
  final int expectedEmployeeCount;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory JobPositionModel.fromJson(Map<String, dynamic> json) =>
      JobPositionModel(
        id: JsonReader.requiredInt(json, HrApiKeys.positionIdKey),
        title: JsonReader.requiredString(json, ApiKeys.titleKey),
        departmentId: JsonReader.optionalInt(json, HrApiKeys.departmentIdKey),
        description: JsonReader.stringOrEmpty(json, ApiKeys.descriptionKey),
        expectedEmployeeCount: JsonReader.requiredInt(
          json,
          HrOrgApiKeys.expectedEmployeeCountKey,
        ),
        isActive: JsonReader.requiredBool(json, HrOrgApiKeys.activeKey),
        createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
        updatedAt: JsonReader.requiredInstant(json, ApiKeys.updatedAtKey),
      );

  JobPositionEntity toEntity() => JobPositionEntity(
    id: id,
    title: title,
    departmentId: departmentId,
    description: description,
    expectedEmployeeCount: expectedEmployeeCount,
    isActive: isActive,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
