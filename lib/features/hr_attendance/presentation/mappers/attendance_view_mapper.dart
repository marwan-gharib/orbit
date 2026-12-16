import 'package:flutter/material.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/features/hr_attendance/presentation/mappers/attendance_labels.dart';
import 'package:orbit/features/hr_attendance/presentation/view_models/attendance_view_model.dart';

/// Turns an [AttendanceEntity] into the [AttendanceViewModel] shown. Times
/// are converted from UTC to the device's time zone here, the one place the
/// conversion happens.
abstract final class AttendanceViewMapper {
  static const int _minutesPerHour = 60;
  static const int _minuteDigits = 2;

  static AttendanceViewModel map(
    AttendanceEntity record,
    Translations t,
    MaterialLocalizations localizations,
  ) {
    final note = record.notes.trim();
    return AttendanceViewModel(
      id: record.id,
      employeeName:
          record.employeeName ??
          t.hr.common.employeeFallback(id: record.employeeId),
      dateLabel: localizations.formatMediumDate(
        DateTime(record.date.year, record.date.month, record.date.day),
      ),
      statusLabel: AttendanceLabels.status(record.status, t),
      statusTone: AttendanceLabels.tone(record.status),
      checkIn: _time(record.checkIn, t, localizations),
      checkOut: _time(record.checkOut, t, localizations),
      worked: _duration(record.workedMinutes, t),
      overtime: _duration(record.overtimeMinutes, t),
      notes: note.isEmpty ? null : note,
    );
  }

  static String _time(
    DateTime? instant,
    Translations t,
    MaterialLocalizations localizations,
  ) {
    if (instant == null) return t.hr.attendance.noTime;
    return localizations.formatTimeOfDay(
      TimeOfDay.fromDateTime(instant.toLocal()),
    );
  }

  static String _duration(int minutes, Translations t) {
    if (minutes <= 0) return t.hr.attendance.noTime;
    return t.hr.attendance.duration(
      hours: minutes ~/ _minutesPerHour,
      minutes: '${minutes % _minutesPerHour}'.padLeft(_minuteDigits, '0'),
    );
  }
}
