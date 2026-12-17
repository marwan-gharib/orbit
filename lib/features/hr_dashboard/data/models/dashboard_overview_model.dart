import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_attendance_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_attention_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_department_headcount_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_hires_exits_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_hiring_pipeline_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_kpis_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_payroll_trend_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_workforce_mix_model.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';

final class DashboardOverviewModel {
  const DashboardOverviewModel({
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
  final DashboardKpisModel kpis;
  final DashboardAttendanceModel attendance;
  final DashboardAttentionModel attention;
  final DashboardHiresExitsModel hiresExits;
  final DashboardWorkforceMixModel workforceMix;
  final DashboardDepartmentHeadcountModel departments;
  final DashboardPayrollTrendModel payrollTrend;
  final DashboardHiringPipelineModel hiringPipeline;

  factory DashboardOverviewModel.fromJson(Map<String, dynamic> json) =>
      DashboardOverviewModel(
        asOf: JsonReader.requiredDate(json, HrDashboardApiKeys.asOfKey),
        rangeMonths: JsonReader.requiredInt(json, HrDashboardApiKeys.rangeKey),
        branchId: JsonReader.optionalInt(json, HrDashboardApiKeys.branchKey),
        kpis: DashboardKpisModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.kpisKey),
        ),
        attendance: DashboardAttendanceModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.attendanceKey),
        ),
        attention: DashboardAttentionModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.attentionKey),
        ),
        hiresExits: DashboardHiresExitsModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.hiresExitsKey),
        ),
        workforceMix: DashboardWorkforceMixModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.workforceMixKey),
        ),
        departments: DashboardDepartmentHeadcountModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.headcountByDepartmentKey),
        ),
        payrollTrend: DashboardPayrollTrendModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.payrollTrendKey),
        ),
        hiringPipeline: DashboardHiringPipelineModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.hiringPipelineKey),
        ),
      );

  DashboardOverviewEntity toEntity() => DashboardOverviewEntity(
    asOf: asOf,
    rangeMonths: rangeMonths,
    branchId: branchId,
    kpis: kpis.toEntity(),
    attendance: attendance.toEntity(),
    attention: attention.toEntity(),
    hiresExits: hiresExits.toEntity(),
    workforceMix: workforceMix.toEntity(),
    departments: departments.toEntity(),
    payrollTrend: payrollTrend.toEntity(),
    hiringPipeline: hiringPipeline.toEntity(),
  );
}
