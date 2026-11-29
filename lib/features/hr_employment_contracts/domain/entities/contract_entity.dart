import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_enums.dart';

/// An employment contract. [endDate] is null for permanent contracts; [wage]
/// is sensitive financial data.
final class ContractEntity extends Equatable {
  const ContractEntity({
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

  String get employeeFullName => '$employeeFirstName $employeeLastName'.trim();

  @override
  List<Object?> get props => [
    id,
    number,
    employeeId,
    employeeFirstName,
    employeeLastName,
    type,
    startDate,
    endDate,
    positionId,
    positionTitle,
    scheduleId,
    scheduleName,
    wage,
    currency,
    status,
    createdAt,
    updatedAt,
  ];
}
