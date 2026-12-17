import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';

/// Wire shape of one department (read-only, so no `toJson`).
final class DepartmentModel {
  const DepartmentModel({
    required this.id,
    required this.name,
    required this.description,
    this.parentId,
    this.managerId,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String name;
  final String description;
  final int? parentId;
  final int? managerId;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory DepartmentModel.fromJson(Map<String, dynamic> json) =>
      DepartmentModel(
        id: JsonReader.requiredInt(json, HrApiKeys.departmentIdKey),
        name: JsonReader.requiredString(json, HrOrgApiKeys.departmentNameKey),
        description: JsonReader.stringOrEmpty(json, ApiKeys.descriptionKey),
        parentId: JsonReader.optionalInt(
          json,
          HrOrgApiKeys.parentDepartmentIdKey,
        ),
        managerId: JsonReader.optionalInt(json, HrApiKeys.managerIdKey),
        isActive: JsonReader.requiredBool(json, HrOrgApiKeys.activeKey),
        createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
        updatedAt: JsonReader.requiredInstant(json, ApiKeys.updatedAtKey),
      );

  DepartmentEntity toEntity() => DepartmentEntity(
    id: id,
    name: name,
    description: description,
    parentId: parentId,
    managerId: managerId,
    isActive: isActive,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
