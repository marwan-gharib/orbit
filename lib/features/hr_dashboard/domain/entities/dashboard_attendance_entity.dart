import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_breakdown_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_day_entity.dart';

final class DashboardAttendanceEntity extends Equatable {
  const DashboardAttendanceEntity({
    required this.date,
    required this.isPublicHoliday,
    required this.totalEmployees,
    required this.checkedIn,
    required this.rate,
    required this.breakdown,
    required this.daily,
  });

  final DateTime date;
  final bool isPublicHoliday;
  final int totalEmployees;
  final int checkedIn;
  final num rate;
  final DashboardAttendanceBreakdownEntity breakdown;
  final List<DashboardAttendanceDayEntity> daily;

  @override
  List<Object?> get props => [
    date,
    isPublicHoliday,
    totalEmployees,
    checkedIn,
    rate,
    breakdown,
    daily,
  ];
}
