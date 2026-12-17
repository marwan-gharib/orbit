import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_payroll_month_entity.dart';

final class DashboardPayrollMonthModel {
  const DashboardPayrollMonthModel({
    required this.month,
    required this.total,
    required this.statusCounts,
  });

  final DateTime month;
  final num total;
  final Map<String, int> statusCounts;

  factory DashboardPayrollMonthModel.fromJson(Map<String, dynamic> json) =>
      DashboardPayrollMonthModel(
        month: DashboardReader.month(json[ApiKeys.monthKey]),
        total: JsonReader.requiredNum(json, ApiKeys.totalKey),
        statusCounts: DashboardReader.counts(
          json,
          HrDashboardApiKeys.statusCountsKey,
        ),
      );

  DashboardPayrollMonthEntity toEntity() => DashboardPayrollMonthEntity(
    month: month,
    total: total,
    statusCounts: statusCounts,
  );
}
