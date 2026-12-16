import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_dashboard_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_payroll_month_model.dart';
import 'package:orbit/features/hr_dashboard/data/models/dashboard_reader.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_payroll_trend_entity.dart';

final class DashboardPayrollTrendModel {
  const DashboardPayrollTrendModel({
    required this.currency,
    required this.months,
    required this.totals,
    required this.current,
    required this.hasOtherCurrencies,
  });

  final String currency;
  final List<DateTime> months;
  final List<num> totals;
  final DashboardPayrollMonthModel current;
  final bool hasOtherCurrencies;

  factory DashboardPayrollTrendModel.fromJson(Map<String, dynamic> json) =>
      DashboardPayrollTrendModel(
        currency: JsonReader.stringOrEmpty(json, ApiKeys.currencyKey),
        months: DashboardReader.months(json, HrDashboardApiKeys.monthsKey),
        totals: DashboardReader.numbers(json, HrDashboardApiKeys.totalsKey),
        current: DashboardPayrollMonthModel.fromJson(
          JsonReader.wrapped(json, HrDashboardApiKeys.currentKey),
        ),
        hasOtherCurrencies: JsonReader.requiredBool(
          json,
          HrDashboardApiKeys.otherCurrenciesPresentKey,
        ),
      );

  DashboardPayrollTrendEntity toEntity() => DashboardPayrollTrendEntity(
    currency: currency,
    months: months,
    totals: totals,
    current: current.toEntity(),
    hasOtherCurrencies: hasOtherCurrencies,
  );
}
