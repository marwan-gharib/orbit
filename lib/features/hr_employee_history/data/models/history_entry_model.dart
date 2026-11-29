import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/change_type.dart';
import 'package:orbit/features/hr_employee_history/data/models/history_wire.dart';

/// Wire shape of one HistoryEntry (read-only endpoint, so no `toJson`).
final class HistoryEntryModel {
  const HistoryEntryModel({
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

  factory HistoryEntryModel.fromJson(Map<String, dynamic> json) =>
      HistoryEntryModel(
        id: JsonReader.requiredInt(json, HrApiKeys.historyIdKey),
        employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
        employeeFirstName: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.employeeFirstNameKey,
        ),
        employeeLastName: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.employeeLastNameKey,
        ),
        employeeCode: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.employeeCodeNestedKey,
        ),
        changeType: HistoryWire.changeType(
          JsonReader.optionalString(json, HrApiKeys.changeTypeKey),
        ),
        oldValue: JsonReader.stringOrEmpty(json, HrApiKeys.oldValueKey),
        newValue: JsonReader.stringOrEmpty(json, HrApiKeys.newValueKey),
        notes: JsonReader.stringOrEmpty(json, HrApiKeys.notesKey),
        changeDate: JsonReader.requiredDate(json, HrApiKeys.changeDateKey),
        recordedById: JsonReader.optionalInt(json, HrApiKeys.recordedByIdKey),
        recordedByFirstName: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.recordedByFirstNameKey,
        ),
        recordedByLastName: JsonReader.stringOrEmpty(
          json,
          HrApiKeys.recordedByLastNameKey,
        ),
        createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
      );

  HistoryEntryEntity toEntity() => HistoryEntryEntity(
    id: id,
    employeeId: employeeId,
    employeeFirstName: employeeFirstName,
    employeeLastName: employeeLastName,
    employeeCode: employeeCode,
    changeType: changeType,
    oldValue: oldValue,
    newValue: newValue,
    notes: notes,
    changeDate: changeDate,
    recordedById: recordedById,
    recordedByFirstName: recordedByFirstName,
    recordedByLastName: recordedByLastName,
    createdAt: createdAt,
  );
}
