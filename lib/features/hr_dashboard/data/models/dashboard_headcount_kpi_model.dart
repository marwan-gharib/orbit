import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_headcount_kpi_entity.dart';

final class DashboardHeadcountKpiModel {
  const DashboardHeadcountKpiModel({
    required this.value,
    this.deltaMonth,
    required this.series,
  });

  final int value;
  final num? deltaMonth;
  final List<num> series;

  factory DashboardHeadcountKpiModel.fromJson(Map<String, dynamic> json) =>
      DashboardHeadcountKpiModel(
        value: JsonReader.requiredInt(json, ApiKeys.valueKey),
        deltaMonth: JsonReader.optionalNum(
          json,
          HrDashboardApiKeys.deltaMonthKey,
        ),
        series: DashboardReader.numbers(json, HrDashboardApiKeys.seriesKey),
      );

  DashboardHeadcountKpiEntity toEntity() => DashboardHeadcountKpiEntity(
    value: value,
    deltaMonth: deltaMonth,
    series: series,
  );
}
