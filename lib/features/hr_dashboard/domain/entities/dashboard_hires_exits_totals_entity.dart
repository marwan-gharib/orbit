import 'package:equatable/equatable.dart';

final class DashboardHiresExitsTotalsEntity extends Equatable {
  const DashboardHiresExitsTotalsEntity({
    required this.hires,
    required this.exits,
    required this.net,
  });

  final int hires;
  final int exits;
  final int net;

  @override
  List<Object?> get props => [hires, exits, net];
}
