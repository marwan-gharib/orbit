import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_enums.dart';

/// Active filters of the contracts list; an unset field means "no
/// filter on it".
final class ContractsFilter extends Equatable {
  const ContractsFilter({
    this.search,
    this.contractNumber,
    this.employeeId,
    this.contractType,
    this.status,
    this.positionId,
    this.scheduleId,
    this.currency,
    this.startDateFrom,
    this.startDateTo,
    this.endDateFrom,
    this.endDateTo,
  });

  final String? search;
  final String? contractNumber;
  final int? employeeId;
  final ContractType? contractType;
  final ContractStatus? status;
  final int? positionId;
  final int? scheduleId;
  final ContractCurrency? currency;
  final DateTime? startDateFrom;
  final DateTime? startDateTo;
  final DateTime? endDateFrom;
  final DateTime? endDateTo;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  ContractsFilter copyWith({
    String? Function()? search,
    String? Function()? contractNumber,
    int? Function()? employeeId,
    ContractType? Function()? contractType,
    ContractStatus? Function()? status,
    int? Function()? positionId,
    int? Function()? scheduleId,
    ContractCurrency? Function()? currency,
    DateTime? Function()? startDateFrom,
    DateTime? Function()? startDateTo,
    DateTime? Function()? endDateFrom,
    DateTime? Function()? endDateTo,
  }) => ContractsFilter(
    search: search != null ? search() : this.search,
    contractNumber: contractNumber != null
        ? contractNumber()
        : this.contractNumber,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    contractType: contractType != null ? contractType() : this.contractType,
    status: status != null ? status() : this.status,
    positionId: positionId != null ? positionId() : this.positionId,
    scheduleId: scheduleId != null ? scheduleId() : this.scheduleId,
    currency: currency != null ? currency() : this.currency,
    startDateFrom: startDateFrom != null ? startDateFrom() : this.startDateFrom,
    startDateTo: startDateTo != null ? startDateTo() : this.startDateTo,
    endDateFrom: endDateFrom != null ? endDateFrom() : this.endDateFrom,
    endDateTo: endDateTo != null ? endDateTo() : this.endDateTo,
  );

  /// The same filter with [query] as its search text (blank clears it).
  ContractsFilter withSearch(String query) {
    final trimmed = query.trim();
    return ContractsFilter(
      search: trimmed.isEmpty ? null : trimmed,
      contractNumber: contractNumber,
      employeeId: employeeId,
      contractType: contractType,
      status: status,
      positionId: positionId,
      scheduleId: scheduleId,
      currency: currency,
      startDateFrom: startDateFrom,
      startDateTo: startDateTo,
      endDateFrom: endDateFrom,
      endDateTo: endDateTo,
    );
  }

  @override
  List<Object?> get props => [
    search,
    contractNumber,
    employeeId,
    contractType,
    status,
    positionId,
    scheduleId,
    currency,
    startDateFrom,
    startDateTo,
    endDateFrom,
    endDateTo,
  ];
}
