import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';
import 'package:orbit/core/widgets/lists/filter_choice_group.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/change_type.dart';
import 'package:orbit/features/hr_employee_history/domain/params/employee_history_filter.dart';
import 'package:orbit/features/hr_employee_history/presentation/mappers/history_labels.dart';

/// Filter sheet of the history list (change type and date range); returns the
/// new filter when applied.
class HistoryFilterSheet extends StatefulWidget {
  const HistoryFilterSheet({required this.filter, super.key});

  final EmployeeHistoryFilter filter;

  @override
  State<HistoryFilterSheet> createState() => _HistoryFilterSheetState();
}

class _HistoryFilterSheetState extends State<HistoryFilterSheet> {
  late ChangeType? _type = widget.filter.changeType;
  late DateTime? _from = widget.filter.changeDateFrom;
  late DateTime? _to = widget.filter.changeDateTo;

  void _apply() => context.pop(
    widget.filter.copyWith(
      changeType: () => _type,
      changeDateFrom: () => _from,
      changeDateTo: () => _to,
    ),
  );

  void _reset() => setState(() {
    _type = null;
    _from = null;
    _to = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.history.filter;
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
          FilterChoiceGroup<ChangeType>(
            label: l.type,
            selected: _type,
            onChanged: (value) => setState(() => _type = value),
            choices: [
              for (final type in ChangeType.values)
                if (type != ChangeType.unknown)
                  FilterChoice(
                    value: type,
                    label: HistoryLabels.type(type, t),
                    icon: HistoryLabels.icon(type),
                  ),
            ],
          ),
          gap,
          FilterDateRangeFields(
            fromLabel: l.from,
            toLabel: l.to,
            from: _from,
            to: _to,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onFromChanged: (value) => setState(() => _from = value),
            onToChanged: (value) => setState(() => _to = value),
          ),
          gap,
        ],
      ),
    );
  }
}
