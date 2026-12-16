import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attendance_day_entity.dart';

final class DashboardAttendanceDayModel {
  const DashboardAttendanceDayModel({
    required this.date,
    required this.checkedIn,
    required this.employed,
    required this.rate,
  });

  final DateTime date;
  final int checkedIn;
  final int employed;
  final num rate;

  factory DashboardAttendanceDayModel.fromJson(Map<String, dynamic> json) =>
      DashboardAttendanceDayModel(
        date: JsonReader.requiredDate(json, HrOrgApiKeys.dateKey),
        checkedIn: JsonReader.requiredInt(
          json,
          HrDashboardApiKeys.checkedInKey,
        ),
        employed: JsonReader.requiredInt(json, HrDashboardApiKeys.employedKey),
        rate: JsonReader.requiredNum(json, HrDashboardApiKeys.rateKey),
      );

  DashboardAttendanceDayEntity toEntity() => DashboardAttendanceDayEntity(
    date: date,
    checkedIn: checkedIn,
    employed: employed,
    rate: rate,
  );
}
