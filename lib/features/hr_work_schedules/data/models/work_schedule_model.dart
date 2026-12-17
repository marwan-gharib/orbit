import 'package:orbit/features/hr_work_schedules/data/models/schedule_line_model.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';

/// Wire shape of one work schedule (read-only, so no `toJson`).
final class WorkScheduleModel {
  const WorkScheduleModel({
    required this.id,
    required this.name,
    required this.timezoneName,
    required this.hoursPerWeek,
    required this.isActive,
    required this.employeeCount,
    required this.contractCount,
    required this.lines,
  });

  final int id;
  final String name;
  final String timezoneName;
  final num hoursPerWeek;
  final bool isActive;
  final int employeeCount;
  final int contractCount;
  final List<ScheduleLineModel> lines;

  factory WorkScheduleModel.fromJson(
    Map<String, dynamic> json,
  ) => WorkScheduleModel(
    id: JsonReader.requiredInt(json, HrApiKeys.scheduleIdKey),
    name: JsonReader.requiredString(json, ApiKeys.nameKey),
    timezoneName: JsonReader.stringOrEmpty(json, HrOrgApiKeys.timezoneNameKey),
    hoursPerWeek: JsonReader.requiredNum(json, HrOrgApiKeys.hoursPerWeekKey),
    isActive: JsonReader.requiredBool(json, HrOrgApiKeys.activeKey),
    employeeCount: JsonReader.requiredInt(json, HrOrgApiKeys.employeeCountKey),
    contractCount: JsonReader.requiredInt(json, HrOrgApiKeys.contractCountKey),
    lines: JsonReader.objectList(
      json,
      HrOrgApiKeys.linesKey,
      ScheduleLineModel.fromJson,
    ),
  );

  WorkScheduleEntity toEntity() => WorkScheduleEntity(
    id: id,
    name: name,
    timezoneName: timezoneName,
    hoursPerWeek: hoursPerWeek,
    isActive: isActive,
    employeeCount: employeeCount,
    contractCount: contractCount,
    lines: [for (final line in lines) line.toEntity()],
  );
}
