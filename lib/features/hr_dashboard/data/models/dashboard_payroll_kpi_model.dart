import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_payroll_kpi_entity.dart';

final class DashboardPayrollKpiModel {
  const DashboardPayrollKpiModel({
    required this.currency,
    required this.month,
    required this.total,
    this.deltaPercent,
    required this.statuses,
    required this.series,
  });

  final String currency;
  final DateTime month;
  final num total;
  final num? deltaPercent;
  final List<String> statuses;
  final List<num> series;

  factory DashboardPayrollKpiModel.fromJson(Map<String, dynamic> json) =>
      DashboardPayrollKpiModel(
        currency: JsonReader.stringOrEmpty(json, ApiKeys.currencyKey),
        month: DashboardReader.month(json[ApiKeys.monthKey]),
        total: JsonReader.requiredNum(json, ApiKeys.totalKey),
        deltaPercent: JsonReader.optionalNum(
          json,
          HrDashboardApiKeys.deltaPctKey,
        ),
        statuses: DashboardReader.strings(json, HrDashboardApiKeys.statusesKey),
        series: DashboardReader.numbers(json, HrDashboardApiKeys.seriesKey),
      );

  DashboardPayrollKpiEntity toEntity() => DashboardPayrollKpiEntity(
    currency: currency,
    month: month,
    total: total,
    deltaPercent: deltaPercent,
    statuses: statuses,
    series: series,
  );
}
