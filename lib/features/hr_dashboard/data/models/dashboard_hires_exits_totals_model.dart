import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_hires_exits_totals_entity.dart';

final class DashboardHiresExitsTotalsModel {
  const DashboardHiresExitsTotalsModel({
    required this.hires,
    required this.exits,
    required this.net,
  });

  final int hires;
  final int exits;
  final int net;

  factory DashboardHiresExitsTotalsModel.fromJson(Map<String, dynamic> json) =>
      DashboardHiresExitsTotalsModel(
        hires: JsonReader.requiredInt(json, HrDashboardApiKeys.hiresKey),
        exits: JsonReader.requiredInt(json, HrDashboardApiKeys.exitsKey),
        net: JsonReader.requiredInt(json, HrDashboardApiKeys.netKey),
      );

  DashboardHiresExitsTotalsEntity toEntity() =>
      DashboardHiresExitsTotalsEntity(hires: hires, exits: exits, net: net);
}
