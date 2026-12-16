import 'package:flutter/material.dart';

/// What the history screens show for one change: display-ready text only.
final class HistoryViewModel {
  const HistoryViewModel({
    required this.id,
    required this.employeeId,
    required this.employeeName,
    required this.employeeCode,
    required this.typeLabel,
    required this.typeIcon,
    required this.typeTint,
    required this.typeOnTint,
    required this.previousValue,
    required this.nextValue,
    required this.changeLabel,
    required this.dateLabel,
    required this.recordedByLabel,
    required this.recordedByName,
    required this.recordedAtLabel,
    this.notes,
  });

  final int id;
  final int employeeId;
  final String employeeName;
  final String employeeCode;
  final String typeLabel;
  final IconData typeIcon;

  /// Background and foreground of the type icon.
  final Color typeTint;
  final Color typeOnTint;
  final String previousValue;
  final String nextValue;

  /// "Junior Dev → Developer" style summary used by the list card.
  final String changeLabel;
  final String dateLabel;
  final String recordedByLabel;
  final String recordedByName;
  final String recordedAtLabel;

  /// `null` when the entry has no notes.
  final String? notes;
}
