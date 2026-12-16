import 'package:equatable/equatable.dart';

final class DashboardTurnoverKpiEntity extends Equatable {
  const DashboardTurnoverKpiEntity({
    required this.rate,
    required this.exits,
    this.deltaPoints,
  });

  final num rate;
  final int exits;
  final num? deltaPoints;

  @override
  List<Object?> get props => [rate, exits, deltaPoints];
}
