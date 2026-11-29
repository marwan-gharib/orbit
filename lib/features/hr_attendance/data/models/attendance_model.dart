import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_status.dart';
import 'package:orbit/features/hr_attendance/data/models/attendance_wire.dart';

/// Wire shape of one Attendance (read-only endpoint, so no `toJson`).
final class AttendanceModel {
  const AttendanceModel({
    required this.id,
    required this.employeeId,
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.workedMinutes,
    required this.overtimeMinutes,
    required this.status,
    required this.notes,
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

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      AttendanceModel(
        id: JsonReader.requiredInt(json, HrApiKeys.attendanceIdKey),
        employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
        date: JsonReader.requiredDate(json, HrApiKeys.attendanceDateKey),
        checkIn: JsonReader.optionalInstant(json, HrApiKeys.checkInKey),
        checkOut: JsonReader.optionalInstant(json, HrApiKeys.checkOutKey),
        workedMinutes: JsonReader.requiredInt(json, HrApiKeys.workedMinutesKey),
        overtimeMinutes: JsonReader.requiredInt(
          json,
          HrApiKeys.overtimeMinutesKey,
        ),
        status: AttendanceWire.status(
          JsonReader.optionalString(json, ApiKeys.statusKey),
        ),
        notes: JsonReader.stringOrEmpty(json, HrApiKeys.notesKey),
      );

  AttendanceEntity toEntity() => AttendanceEntity(
    id: id,
    employeeId: employeeId,
    date: date,
    checkIn: checkIn,
    checkOut: checkOut,
    workedMinutes: workedMinutes,
    overtimeMinutes: overtimeMinutes,
    status: status,
    notes: notes,
  );
}
