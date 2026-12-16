import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_attendance_kpi_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_headcount_kpi_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_payroll_kpi_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_turnover_kpi_model.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_kpis_entity.dart';

final class DashboardKpisModel {
  const DashboardKpisModel({
    required this.headcount,
    required this.attendance,
    required this.turnover,
    required this.payroll,
  });

  final DashboardHeadcountKpiModel headcount;
  final DashboardAttendanceKpiModel attendance;
  final DashboardTurnoverKpiModel turnover;
  final DashboardPayrollKpiModel payroll;

  factory DashboardKpisModel.fromJson(Map<String, dynamic> json) =>
      DashboardKpisModel(
        headcount: DashboardHeadcountKpiModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.headcountKey),
        ),
        attendance: DashboardAttendanceKpiModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.attendanceKey),
        ),
        turnover: DashboardTurnoverKpiModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.turnoverKey),
        ),
        payroll: DashboardPayrollKpiModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.payrollKey),
        ),
      );

  DashboardKpisEntity toEntity() => DashboardKpisEntity(
    headcount: headcount.toEntity(),
    attendance: attendance.toEntity(),
    turnover: turnover.toEntity(),
    payroll: payroll.toEntity(),
  );
}
