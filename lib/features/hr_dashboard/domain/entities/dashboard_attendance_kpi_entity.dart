import 'package:equatable/equatable.dart';

final class DashboardAttendanceKpiEntity extends Equatable {
  const DashboardAttendanceKpiEntity({
    required this.rate,
    required this.checkedIn,
    required this.totalEmployees,
    this.deltaPoints,
    required this.series,
  });

  final num rate;
  final int checkedIn;
  final int totalEmployees;
  final num? deltaPoints;
  final List<num> series;

  @override
  List<Object?> get props => [
    rate,
    checkedIn,
    totalEmployees,
    deltaPoints,
    series,
  ];
}
