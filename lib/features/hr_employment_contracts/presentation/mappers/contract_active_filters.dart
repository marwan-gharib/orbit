import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/contracts_filter.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/mappers/contract_labels.dart';

/// The removable chips that describe a [ContractsFilter] (the search text
/// lives in the search box, so it is not a chip).
abstract final class ContractActiveFilters {
  static const String _employeeId = 'employee';
  static const String _typeId = 'type';
  static const String _statusId = 'status';
  static const String _currencyId = 'currency';
  static const String _startFromId = 'startFrom';
  static const String _startToId = 'startTo';
  static const String _endFromId = 'endFrom';
  static const String _endToId = 'endTo';

  /// How many filters of the filter sheet are on.
  static int sheetCount(ContractsFilter filter) => [
    filter.contractType,
    filter.status,
    filter.currency,
    filter.startDateFrom,
    filter.startDateTo,
    filter.endDateFrom,
    filter.endDateTo,
  ].where((value) => value != null).length;

  static List<ActiveFilter> of(
    ContractsFilter filter,
    Translations t,
    String? employeeName,
    void Function(ContractsFilter filter) onChanged,
  ) {
    final l = t.hr.contracts.chips;
    return [
      if (filter.employeeId != null)
        ActiveFilter(
          id: _employeeId,
          label: t.hr.common.employeeChip(
            name:
                employeeName ??
                t.hr.common.employeeFallback(id: filter.employeeId!),
          ),
          onRemoved: () => onChanged(filter.copyWith(employeeId: () => null)),
        ),
      if (filter.contractType != null)
        ActiveFilter(
          id: _typeId,
          label: l.type(value: ContractLabels.type(filter.contractType!, t)),
          onRemoved: () => onChanged(filter.copyWith(contractType: () => null)),
        ),
      if (filter.status != null)
        ActiveFilter(
          id: _statusId,
          label: l.status(value: ContractLabels.status(filter.status!, t)),
          onRemoved: () => onChanged(filter.copyWith(status: () => null)),
        ),
      if (filter.currency != null)
        ActiveFilter(
          id: _currencyId,
          label: l.currency(
            value: ContractLabels.currency(filter.currency!, t),
          ),
          onRemoved: () => onChanged(filter.copyWith(currency: () => null)),
        ),
      if (filter.startDateFrom != null)
        ActiveFilter(
          id: _startFromId,
          label: l.startFrom(date: Formatters.crmDate(filter.startDateFrom!)),
          onRemoved: () =>
              onChanged(filter.copyWith(startDateFrom: () => null)),
        ),
      if (filter.startDateTo != null)
        ActiveFilter(
          id: _startToId,
          label: l.startTo(date: Formatters.crmDate(filter.startDateTo!)),
          onRemoved: () => onChanged(filter.copyWith(startDateTo: () => null)),
        ),
      if (filter.endDateFrom != null)
        ActiveFilter(
          id: _endFromId,
          label: l.endFrom(date: Formatters.crmDate(filter.endDateFrom!)),
          onRemoved: () => onChanged(filter.copyWith(endDateFrom: () => null)),
        ),
      if (filter.endDateTo != null)
        ActiveFilter(
          id: _endToId,
          label: l.endTo(date: Formatters.crmDate(filter.endDateTo!)),
          onRemoved: () => onChanged(filter.copyWith(endDateTo: () => null)),
        ),
    ];
  }
}
