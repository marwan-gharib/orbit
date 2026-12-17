import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_hires_exits_totals_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_hires_exits_entity.dart';

final class DashboardHiresExitsModel {
  const DashboardHiresExitsModel({
    required this.months,
    required this.hires,
    required this.exits,
    required this.totals,
  });

  final List<DateTime> months;
  final List<num> hires;
  final List<num> exits;
  final DashboardHiresExitsTotalsModel totals;

  factory DashboardHiresExitsModel.fromJson(Map<String, dynamic> json) =>
      DashboardHiresExitsModel(
        months: DashboardReader.months(json, HrDashboardApiKeys.monthsKey),
        hires: DashboardReader.numbers(json, HrDashboardApiKeys.hiresKey),
        exits: DashboardReader.numbers(json, HrDashboardApiKeys.exitsKey),
        totals: DashboardHiresExitsTotalsModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.totalsKey),
        ),
      );

  DashboardHiresExitsEntity toEntity() => DashboardHiresExitsEntity(
    months: months,
    hires: hires,
    exits: exits,
    totals: totals.toEntity(),
  );
}
