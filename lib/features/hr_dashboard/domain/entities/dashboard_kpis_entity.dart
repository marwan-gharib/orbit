import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_kpi_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_headcount_kpi_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_payroll_kpi_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_turnover_kpi_entity.dart';

final class DashboardKpisEntity extends Equatable {
  const DashboardKpisEntity({
    required this.headcount,
    required this.attendance,
    required this.turnover,
    required this.payroll,
  });

  final DashboardHeadcountKpiEntity headcount;
  final DashboardAttendanceKpiEntity attendance;
  final DashboardTurnoverKpiEntity turnover;
  final DashboardPayrollKpiEntity payroll;

  @override
  List<Object?> get props => [headcount, attendance, turnover, payroll];
}
