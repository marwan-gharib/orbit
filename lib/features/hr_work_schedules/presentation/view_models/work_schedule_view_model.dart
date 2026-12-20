import 'package:orbit/core/widgets/status_badge.dart';

/// What the work schedules screens show: display-ready text only.
final class WorkScheduleViewModel {
  const WorkScheduleViewModel({
    required this.id,
    required this.name,
    required this.timezone,
    required this.hoursLabel,
    required this.employeesLabel,
    required this.contractsLabel,
    required this.isActive,
    required this.statusLabel,
    required this.statusTone,
    required this.lines,
  });

  final int id;
  final String name;
  final String timezone;
  final String hoursLabel;
  final String employeesLabel;
  final String contractsLabel;
  final bool isActive;
  final String statusLabel;
  final AppStatus statusTone;
  final List<WorkScheduleLineViewModel> lines;
}

/// One working day of a schedule, as shown.
final class WorkScheduleLineViewModel {
  const WorkScheduleLineViewModel({
    required this.day,
    required this.time,
    required this.breakLabel,
  });

  final String day;
  final String time;
  final String breakLabel;
}
