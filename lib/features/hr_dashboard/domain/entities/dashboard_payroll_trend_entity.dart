import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_payroll_month_entity.dart';

final class DashboardPayrollTrendEntity extends Equatable {
  const DashboardPayrollTrendEntity({
    required this.currency,
    required this.months,
    required this.totals,
    required this.current,
    required this.hasOtherCurrencies,
  });

  final String currency;
  final List<DateTime> months;
  final List<num> totals;
  final DashboardPayrollMonthEntity current;
  final bool hasOtherCurrencies;

  @override
  List<Object?> get props => [
    currency,
    months,
    totals,
    current,
    hasOtherCurrencies,
  ];
}
