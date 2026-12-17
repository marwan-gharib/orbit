import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/schedule_weekday.dart';

/// One working day of a schedule. [startTime] and [endTime] are wall-clock
/// times (`HH:mm:ss`) in the schedule's timezone.
final class ScheduleLineEntity extends Equatable {
  const ScheduleLineEntity({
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

  @override
  List<Object?> get props => [id, weekday, startTime, endTime, breakMinutes];
}
