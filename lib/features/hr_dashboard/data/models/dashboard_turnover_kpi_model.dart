import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_turnover_kpi_entity.dart';

final class DashboardTurnoverKpiModel {
  const DashboardTurnoverKpiModel({
    required this.rate,
    required this.exits,
    this.deltaPoints,
  });

  final num rate;
  final int exits;
  final num? deltaPoints;

  factory DashboardTurnoverKpiModel.fromJson(Map<String, dynamic> json) =>
      DashboardTurnoverKpiModel(
        rate: JsonReader.requiredNum(json, HrDashboardApiKeys.rateKey),
        exits: JsonReader.requiredInt(json, HrDashboardApiKeys.exitsKey),
        deltaPoints: JsonReader.optionalNum(
          json,
          HrDashboardApiKeys.deltaPtsKey,
        ),
      );

  DashboardTurnoverKpiEntity toEntity() => DashboardTurnoverKpiEntity(
    rate: rate,
    exits: exits,
    deltaPoints: deltaPoints,
  );
}
