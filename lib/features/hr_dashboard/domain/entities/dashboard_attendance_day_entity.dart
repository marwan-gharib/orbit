import 'package:equatable/equatable.dart';

final class DashboardAttendanceDayEntity extends Equatable {
  const DashboardAttendanceDayEntity({
    required this.date,
    required this.checkedIn,
    required this.employed,
    required this.rate,
  });

  final DateTime date;
  final int checkedIn;
  final int employed;
  final num rate;

  @override
  List<Object?> get props => [date, checkedIn, employed, rate];
}
