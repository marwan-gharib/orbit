import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/mappers/contract_labels.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/view_models/contract_view_model.dart';

/// Turns a [ContractEntity] into the [ContractViewModel] shown. The wage is
/// formatted here and also provided hidden behind dots for the details screen.
abstract final class ContractViewMapper {
  static const String _maskCharacter = '•';
  static const int _maskLength = 6;

  static ContractViewModel map(ContractEntity contract, Translations t) {
    final l = t.hr.contracts;
    final common = t.hr.common;
    final start = Formatters.crmDate(contract.startDate);
    final end = contract.endDate == null
        ? l.openEnded
        : Formatters.crmDate(contract.endDate!);
    final code = ContractLabels.currencyCode(contract.currency);
    final mask = _maskCharacter * _maskLength;

    return ContractViewModel(
      id: contract.id,
      number: contract.number,
      employeeId: contract.employeeId,
      employeeName: contract.employeeFullName.isEmpty
          ? common.employeeFallback(id: contract.employeeId)
          : contract.employeeFullName,
      positionTitle: _orNotProvided(contract.positionTitle, t),
      scheduleName: _orNotProvided(contract.scheduleName, t),
      typeLabel: ContractLabels.type(contract.type, t),
      statusLabel: ContractLabels.status(contract.status, t),
      statusTone: ContractLabels.statusTone(contract.status),
      periodLabel: l.period(start: start, end: end),
      startLabel: start,
      endLabel: end,
      wage: code == null
          ? Formatters.compact(contract.wage)
          : Formatters.money(contract.wage, code),
      maskedWage: code == null ? mask : '$mask $code',
      createdLabel: Formatters.crmDate(contract.createdAt.toLocal()),
      updatedLabel: Formatters.crmDate(contract.updatedAt.toLocal()),
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();
}
