import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/schedule_line_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/schedule_weekday.dart';

/// Wire shape of one schedule line.
final class ScheduleLineModel {
  const ScheduleLineModel({
    required this.id,
    required this.weekday,
    required this.startTime,
    required this.endTime,
    required this.breakMinutes,
  });

  final int id;
  final ScheduleWeekday weekday;
  final String startTime;
  final String endTime;
  final int breakMinutes;

  factory ScheduleLineModel.fromJson(
    Map<String, dynamic> json,
  ) => ScheduleLineModel(
    id: JsonReader.requiredInt(json, HrOrgApiKeys.lineIdKey),
    weekday: _weekday(JsonReader.requiredInt(json, HrOrgApiKeys.weekdayKey)),
    startTime: JsonReader.requiredString(json, HrOrgApiKeys.startTimeKey),
    endTime: JsonReader.requiredString(json, HrOrgApiKeys.endTimeKey),
    breakMinutes: JsonReader.requiredInt(json, HrOrgApiKeys.breakMinutesKey),
  );

  static ScheduleWeekday _weekday(int value) =>
      value >= 0 && value < ScheduleWeekday.unknown.index
      ? ScheduleWeekday.values[value]
      : ScheduleWeekday.unknown;

  ScheduleLineEntity toEntity() => ScheduleLineEntity(
    id: id,
    weekday: weekday,
    startTime: startTime,
    endTime: endTime,
    breakMinutes: breakMinutes,
  );
}
