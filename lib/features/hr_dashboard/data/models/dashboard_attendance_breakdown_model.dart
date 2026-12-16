import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_breakdown_entity.dart';

final class DashboardAttendanceBreakdownModel {
  const DashboardAttendanceBreakdownModel({
    required this.present,
    required this.late,
    required this.onLeave,
    required this.absent,
    required this.holiday,
  });

  final int present;
  final int late;
  final int onLeave;
  final int absent;
  final int holiday;

  factory DashboardAttendanceBreakdownModel.fromJson(
    Map<String, dynamic> json,
  ) => DashboardAttendanceBreakdownModel(
    present: JsonReader.requiredInt(json, HrDashboardApiKeys.presentKey),
    late: JsonReader.requiredInt(json, HrDashboardApiKeys.lateKey),
    onLeave: JsonReader.requiredInt(json, HrDashboardApiKeys.onLeaveKey),
    absent: JsonReader.requiredInt(json, HrDashboardApiKeys.absentKey),
    holiday: JsonReader.requiredInt(json, HrOrgApiKeys.holidayKey),
  );

  DashboardAttendanceBreakdownEntity toEntity() =>
      DashboardAttendanceBreakdownEntity(
        present: present,
        late: late,
        onLeave: onLeave,
        absent: absent,
        holiday: holiday,
      );
}
