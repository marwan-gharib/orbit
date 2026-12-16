import 'package:equatable/equatable.dart';

final class DashboardPayrollKpiEntity extends Equatable {
  const DashboardPayrollKpiEntity({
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

  @override
  List<Object?> get props => [
    currency,
    month,
    total,
    deltaPercent,
    statuses,
    series,
  ];
}
