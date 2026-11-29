import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/change_type.dart';

/// One career change of an employee. [oldValue] and [newValue] are free-form
/// text, even for salary changes.
final class HistoryEntryEntity extends Equatable {
  const HistoryEntryEntity({
    required this.id,
    required this.employeeId,
    required this.employeeFirstName,
    required this.employeeLastName,
    required this.employeeCode,
    required this.changeType,
    required this.oldValue,
    required this.newValue,
    required this.notes,
    required this.changeDate,
    this.recordedById,
    required this.recordedByFirstName,
    required this.recordedByLastName,
    required this.createdAt,
  });

  final int id;
  final int employeeId;
  final String employeeFirstName;
  final String employeeLastName;
  final String employeeCode;
  final ChangeType changeType;
  final String oldValue;
  final String newValue;
  final String notes;
  final DateTime changeDate;
  final int? recordedById;
  final String recordedByFirstName;
  final String recordedByLastName;
  final DateTime createdAt;

  String get employeeFullName => '$employeeFirstName $employeeLastName'.trim();

  String get recordedByFullName =>
      '$recordedByFirstName $recordedByLastName'.trim();

  @override
  List<Object?> get props => [
    id,
    employeeId,
    employeeFirstName,
    employeeLastName,
    employeeCode,
    changeType,
    oldValue,
    newValue,
    notes,
    changeDate,
    recordedById,
    recordedByFirstName,
    recordedByLastName,
    createdAt,
  ];
}
