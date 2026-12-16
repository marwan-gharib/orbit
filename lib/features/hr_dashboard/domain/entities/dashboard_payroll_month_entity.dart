import 'package:equatable/equatable.dart';

final class DashboardPayrollMonthEntity extends Equatable {
  const DashboardPayrollMonthEntity({
    required this.month,
    required this.total,
    required this.statusCounts,
  });

  final DateTime month;
  final num total;
  final Map<String, int> statusCounts;

  @override
  List<Object?> get props => [month, total, statusCounts];
}
