import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/schedule_weekday.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/presentation/view_models/work_schedule_view_model.dart';

/// Turns a [WorkScheduleEntity] into the [WorkScheduleViewModel] shown.
abstract final class WorkScheduleViewMapper {
  static WorkScheduleViewModel map(WorkScheduleEntity e, Translations t) {
    final l = t.hr.workSchedules;
    return WorkScheduleViewModel(
      id: e.id,
      name: e.name,
      timezone: _orNotProvided(e.timezoneName, t),
      hoursLabel: l.hoursPerWeek(value: Formatters.compact(e.hoursPerWeek)),
      employeesLabel: l.employeesCount(n: e.employeeCount),
      contractsLabel: l.contractsCount(n: e.contractCount),
      isActive: e.isActive,
      statusLabel: e.isActive ? l.status.active : l.status.inactive,
      statusTone: e.isActive ? AppStatus.success : AppStatus.neutral,
      lines: [
        for (final line in e.lines)
          WorkScheduleLineViewModel(
            day: _day(line.weekday, t),
            time: _range(line.startTime, line.endTime, t),
            breakLabel: line.breakMinutes == 0
                ? l.noBreak
                : l.breakMinutes(n: line.breakMinutes),
          ),
      ],
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();

  static String _hm(String value) =>
      value.length >= 5 ? value.substring(0, 5) : value;

  static String _range(String start, String end, Translations t) =>
      t.hr.workSchedules.timeRange(start: _hm(start), end: _hm(end));

  static String _day(ScheduleWeekday day, Translations t) {
    final l = t.hr.workSchedules;
    return switch (day) {
      ScheduleWeekday.saturday => l.days.saturday,
      ScheduleWeekday.sunday => l.days.sunday,
      ScheduleWeekday.monday => l.days.monday,
      ScheduleWeekday.tuesday => l.days.tuesday,
      ScheduleWeekday.wednesday => l.days.wednesday,
      ScheduleWeekday.thursday => l.days.thursday,
      ScheduleWeekday.friday => l.days.friday,
      ScheduleWeekday.unknown => l.days.unknown,
    };
  }
}
