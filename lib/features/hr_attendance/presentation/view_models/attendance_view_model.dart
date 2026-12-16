import 'package:orbit/core/widgets/status_badge.dart';

/// What the attendance list shows for one record: display-ready text only.
final class AttendanceViewModel {
  const AttendanceViewModel({
    required this.id,
    required this.employeeName,
    required this.dateLabel,
    required this.statusLabel,
    required this.statusTone,
    required this.checkIn,
    required this.checkOut,
    required this.worked,
    required this.overtime,
    this.notes,
  });

  final int id;
  final String employeeName;
  final String dateLabel;
  final String statusLabel;
  final AppStatus statusTone;
  final String checkIn;
  final String checkOut;
  final String worked;
  final String overtime;

  /// `null` when the record has no note.
  final String? notes;
}
