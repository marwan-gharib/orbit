import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';
import 'package:orbit/core/widgets/lists/filter_choice_group.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_enums.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/contracts_filter.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/mappers/contract_labels.dart';

/// Filter sheet of the contract list (type, status, currency, start and end
/// date ranges); returns the new filter when applied.
class ContractFilterSheet extends StatefulWidget {
  const ContractFilterSheet({required this.filter, super.key});

  final ContractsFilter filter;

  @override
  State<ContractFilterSheet> createState() => _ContractFilterSheetState();
}

class _ContractFilterSheetState extends State<ContractFilterSheet> {
  late ContractType? _type = widget.filter.contractType;
  late ContractStatus? _status = widget.filter.status;
  late ContractCurrency? _currency = widget.filter.currency;
  late DateTime? _startFrom = widget.filter.startDateFrom;
  late DateTime? _startTo = widget.filter.startDateTo;
  late DateTime? _endFrom = widget.filter.endDateFrom;
  late DateTime? _endTo = widget.filter.endDateTo;

  void _apply() => context.pop(
    widget.filter.copyWith(
      contractType: () => _type,
      status: () => _status,
      currency: () => _currency,
      startDateFrom: () => _startFrom,
      startDateTo: () => _startTo,
      endDateFrom: () => _endFrom,
      endDateTo: () => _endTo,
    ),
  );

  void _reset() => setState(() {
    _type = null;
    _status = null;
    _currency = null;
    _startFrom = null;
    _startTo = null;
    _endFrom = null;
    _endTo = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.contracts.filter;
    final gap = SizedBox(height: AppSpacing.lg);

    return FilterSheetScaffold(
      title: l.title,
      applyLabel: t.hr.common.applyFilters,
      resetLabel: t.hr.common.resetFilters,
      onApply: _apply,
      onReset: _reset,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FilterChoiceGroup<ContractStatus>(
            label: l.status,
            selected: _status,
            onChanged: (value) => setState(() => _status = value),
            choices: [
              for (final status in ContractStatus.values)
                if (status != ContractStatus.unknown)
                  FilterChoice(
                    value: status,
                    label: ContractLabels.status(status, t),
                  ),
            ],
          ),
          gap,
          FilterChoiceGroup<ContractType>(
            label: l.type,
            selected: _type,
            onChanged: (value) => setState(() => _type = value),
            choices: [
              for (final type in ContractType.values)
                if (type != ContractType.unknown)
                  FilterChoice(
                    value: type,
                    label: ContractLabels.type(type, t),
                  ),
            ],
          ),
          gap,
          FilterChoiceGroup<ContractCurrency>(
            label: l.currency,
            selected: _currency,
            onChanged: (value) => setState(() => _currency = value),
            choices: [
              for (final currency in ContractCurrency.values)
                if (currency != ContractCurrency.unknown)
                  FilterChoice(
                    value: currency,
                    label: ContractLabels.currency(currency, t),
                  ),
            ],
          ),
          gap,
          FilterDateRangeFields(
            fromLabel: l.startFrom,
            toLabel: l.startTo,
            from: _startFrom,
            to: _startTo,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onFromChanged: (value) => setState(() => _startFrom = value),
            onToChanged: (value) => setState(() => _startTo = value),
          ),
          gap,
          FilterDateRangeFields(
            fromLabel: l.endFrom,
            toLabel: l.endTo,
            from: _endFrom,
            to: _endTo,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onFromChanged: (value) => setState(() => _endFrom = value),
            onToChanged: (value) => setState(() => _endTo = value),
          ),
          gap,
        ],
      ),
    );
  }
}
