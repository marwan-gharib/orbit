import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_kpi_entity.dart';

final class DashboardAttendanceKpiModel {
  const DashboardAttendanceKpiModel({
    required this.rate,
    required this.checkedIn,
    required this.totalEmployees,
    this.deltaPoints,
    required this.series,
  });

  final num rate;
  final int checkedIn;
  final int totalEmployees;
  final num? deltaPoints;
  final List<num> series;

  factory DashboardAttendanceKpiModel.fromJson(
    Map<String, dynamic> json,
  ) => DashboardAttendanceKpiModel(
    rate: JsonReader.requiredNum(json, HrDashboardApiKeys.rateKey),
    checkedIn: JsonReader.requiredInt(json, HrDashboardApiKeys.checkedInKey),
    totalEmployees: JsonReader.requiredInt(
      json,
      HrDashboardApiKeys.totalEmployeesKey,
    ),
    deltaPoints: JsonReader.optionalNum(json, HrDashboardApiKeys.deltaPtsKey),
    series: DashboardReader.numbers(json, HrDashboardApiKeys.seriesKey),
  );

  DashboardAttendanceKpiEntity toEntity() => DashboardAttendanceKpiEntity(
    rate: rate,
    checkedIn: checkedIn,
    totalEmployees: totalEmployees,
    deltaPoints: deltaPoints,
    series: series,
  );
}
