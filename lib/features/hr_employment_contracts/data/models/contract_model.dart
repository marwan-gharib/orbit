import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_enums.dart';
import 'package:orbit/features/hr_employment_contracts/data/models/contract_wire.dart';

/// Wire shape of one Contract (read-only endpoint, so no `toJson`).
final class ContractModel {
  const ContractModel({
    required this.id,
    required this.number,
    required this.employeeId,
    required this.employeeFirstName,
    required this.employeeLastName,
    required this.type,
    required this.startDate,
    this.endDate,
    required this.positionId,
    required this.positionTitle,
    required this.scheduleId,
    required this.scheduleName,
    required this.wage,
    required this.currency,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String number;
  final int employeeId;
  final String employeeFirstName;
  final String employeeLastName;
  final ContractType type;
  final DateTime startDate;
  final DateTime? endDate;
  final int positionId;
  final String positionTitle;
  final int scheduleId;
  final String scheduleName;
  final num wage;
  final ContractCurrency currency;
  final ContractStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  factory ContractModel.fromJson(Map<String, dynamic> json) => ContractModel(
    id: JsonReader.requiredInt(json, HrApiKeys.contractIdKey),
    number: JsonReader.requiredString(json, HrApiKeys.contractNumberKey),
    employeeId: JsonReader.requiredInt(json, ApiKeys.employeeIdKey),
    employeeFirstName: JsonReader.stringOrEmpty(
      json,
      HrApiKeys.employeeFirstNameKey,
    ),
    employeeLastName: JsonReader.stringOrEmpty(
      json,
      HrApiKeys.employeeLastNameKey,
    ),
    type: ContractWire.type(
      JsonReader.optionalString(json, HrApiKeys.contractTypeKey),
    ),
    startDate: JsonReader.requiredDate(json, HrApiKeys.startDateKey),
    endDate: JsonReader.optionalDate(json, HrApiKeys.endDateKey),
    positionId: JsonReader.requiredInt(json, HrApiKeys.positionIdKey),
    positionTitle: JsonReader.stringOrEmpty(json, HrApiKeys.positionTitleKey),
    scheduleId: JsonReader.requiredInt(json, HrApiKeys.scheduleIdKey),
    scheduleName: JsonReader.stringOrEmpty(json, HrApiKeys.scheduleNameKey),
    wage: JsonReader.requiredNum(json, HrApiKeys.wageKey),
    currency: ContractWire.currency(
      JsonReader.optionalString(json, ApiKeys.currencyKey),
    ),
    status: ContractWire.status(
      JsonReader.optionalString(json, ApiKeys.statusKey),
    ),
    createdAt: JsonReader.requiredInstant(json, ApiKeys.createdAtKey),
    updatedAt: JsonReader.requiredInstant(json, ApiKeys.updatedAtKey),
  );

  ContractEntity toEntity() => ContractEntity(
    id: id,
    number: number,
    employeeId: employeeId,
    employeeFirstName: employeeFirstName,
    employeeLastName: employeeLastName,
    type: type,
    startDate: startDate,
    endDate: endDate,
    positionId: positionId,
    positionTitle: positionTitle,
    scheduleId: scheduleId,
    scheduleName: scheduleName,
    wage: wage,
    currency: currency,
    status: status,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}
