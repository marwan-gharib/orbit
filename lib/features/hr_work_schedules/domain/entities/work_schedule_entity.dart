import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/schedule_line_entity.dart';

/// A weekly work schedule with its daily lines.
final class WorkScheduleEntity extends Equatable {
  const WorkScheduleEntity({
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
  final List<ScheduleLineEntity> lines;

  @override
  List<Object?> get props => [
    id,
    name,
    timezoneName,
    hoursPerWeek,
    isActive,
    employeeCount,
    contractCount,
    lines,
  ];
}
