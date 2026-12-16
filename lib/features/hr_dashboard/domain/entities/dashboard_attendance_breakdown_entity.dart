import 'package:equatable/equatable.dart';

final class DashboardAttendanceBreakdownEntity extends Equatable {
  const DashboardAttendanceBreakdownEntity({
    required this.present,
    required this.late,
    required this.onLeave,
    required this.absent,
    required this.holiday,
  });

  final int present;
  final int late;
  final int onLeave;
  final int absent;
  final int holiday;

  @override
  List<Object?> get props => [present, late, onLeave, absent, holiday];
}
