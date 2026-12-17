import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_hires_exits_totals_entity.dart';

final class DashboardHiresExitsEntity extends Equatable {
  const DashboardHiresExitsEntity({
    required this.months,
    required this.hires,
    required this.exits,
    required this.totals,
  });

  final List<DateTime> months;
  final List<num> hires;
  final List<num> exits;
  final DashboardHiresExitsTotalsEntity totals;

  @override
  List<Object?> get props => [months, hires, exits, totals];
}
