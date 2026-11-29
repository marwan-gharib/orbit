import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_status.dart';

/// One employee's attendance for one day. [date] is the calendar day (UTC
/// midnight); [checkIn] and [checkOut] are UTC instants. [employeeName] is
/// filled in by the use case and stays null when it could not be resolved.
final class AttendanceEntity extends Equatable {
  const AttendanceEntity({
    required this.id,
    required this.employeeId,
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.workedMinutes,
    required this.overtimeMinutes,
    required this.status,
    required this.notes,
    this.employeeName,
  });

  final int id;
  final int employeeId;
  final DateTime date;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final int workedMinutes;
  final int overtimeMinutes;
  final AttendanceStatus status;
  final String notes;
  final String? employeeName;

  AttendanceEntity copyWith({String? employeeName}) => AttendanceEntity(
    id: id,
    employeeId: employeeId,
    date: date,
    checkIn: checkIn,
    checkOut: checkOut,
    workedMinutes: workedMinutes,
    overtimeMinutes: overtimeMinutes,
    status: status,
    notes: notes,
    employeeName: employeeName ?? this.employeeName,
  );

  @override
  List<Object?> get props => [
    id,
    employeeId,
    date,
    checkIn,
    checkOut,
    workedMinutes,
    overtimeMinutes,
    status,
    notes,
    employeeName,
  ];
}
