import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_attendance_breakdown_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_attendance_day_model.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_entity.dart';

final class DashboardAttendanceModel {
  const DashboardAttendanceModel({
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
  final DashboardAttendanceBreakdownModel breakdown;
  final List<DashboardAttendanceDayModel> daily;

  factory DashboardAttendanceModel.fromJson(Map<String, dynamic> json) =>
      DashboardAttendanceModel(
        date: JsonReader.requiredDate(json, HrOrgApiKeys.dateKey),
        isPublicHoliday: JsonReader.requiredBool(
          json,
          HrDashboardApiKeys.isPublicHolidayKey,
        ),
        totalEmployees: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.totalEmployeesKey,
        ),
        checkedIn: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.checkedInKey,
        ),
        rate: JsonReader.requiredNum(json, HrDashboardApiKeys.rateKey),
        breakdown: DashboardAttendanceBreakdownModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.breakdownKey),
        ),
        daily: JsonReader.objectList(
          json,
          HrDashboardApiKeys.dailyKey,
          DashboardAttendanceDayModel.fromJson,
        ),
      );

  DashboardAttendanceEntity toEntity() => DashboardAttendanceEntity(
    date: date,
    isPublicHoliday: isPublicHoliday,
    totalEmployees: totalEmployees,
    checkedIn: checkedIn,
    rate: rate,
    breakdown: breakdown.toEntity(),
    daily: [for (final item in daily) item.toEntity()],
  );
}
