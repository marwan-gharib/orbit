import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attention_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_department_headcount_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_hires_exits_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_hiring_pipeline_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_kpis_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_payroll_trend_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_workforce_mix_entity.dart';

final class DashboardOverviewEntity extends Equatable {
  const DashboardOverviewEntity({
    required this.asOf,
    required this.rangeMonths,
    this.branchId,
    required this.kpis,
    required this.attendance,
    required this.attention,
    required this.hiresExits,
    required this.workforceMix,
    required this.departments,
    required this.payrollTrend,
    required this.hiringPipeline,
  });

  final DateTime asOf;
  final int rangeMonths;
  final int? branchId;
  final DashboardKpisEntity kpis;
  final DashboardAttendanceEntity attendance;
  final DashboardAttentionEntity attention;
  final DashboardHiresExitsEntity hiresExits;
  final DashboardWorkforceMixEntity workforceMix;
  final DashboardDepartmentHeadcountEntity departments;
  final DashboardPayrollTrendEntity payrollTrend;
  final DashboardHiringPipelineEntity hiringPipeline;

  @override
  List<Object?> get props => [
    asOf,
    rangeMonths,
    branchId,
    kpis,
    attendance,
    attention,
    hiresExits,
    workforceMix,
    departments,
    payrollTrend,
    hiringPipeline,
  ];
}
