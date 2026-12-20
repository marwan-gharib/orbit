import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';
import 'package:orbit/core/widgets/lists/filter_choice_group.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/public_holidays_filter.dart';

/// Filter sheet of the public holiday list; returns the new filter when applied.
class PublicHolidayFilterSheet extends StatefulWidget {
  const PublicHolidayFilterSheet({required this.filter, super.key});

  final PublicHolidaysFilter filter;

  @override
  State<PublicHolidayFilterSheet> createState() =>
      _PublicHolidayFilterSheetState();
}

class _PublicHolidayFilterSheetState extends State<PublicHolidayFilterSheet> {
  late bool? _isRecurring = widget.filter.isRecurring;
  late DateTime? _dateFrom = widget.filter.dateFrom;
  late DateTime? _dateTo = widget.filter.dateTo;

  void _apply() => context.pop(
    widget.filter.copyWith(
      isRecurring: () => _isRecurring,
      dateFrom: () => _dateFrom,
      dateTo: () => _dateTo,
    ),
  );

  void _reset() => setState(() {
    _isRecurring = null;
    _dateFrom = null;
    _dateTo = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.publicHolidays.filter;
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
          FilterChoiceGroup<bool>(
            label: l.recurring,
            selected: _isRecurring,
            onChanged: (value) => setState(() => _isRecurring = value),
            choices: [
              FilterChoice(value: true, label: l.recurringOption),
              FilterChoice(value: false, label: l.oneOffOption),
            ],
          ),
          gap,
          FilterDateRangeFields(
            fromLabel: l.dateFrom,
            toLabel: l.dateTo,
            from: _dateFrom,
            to: _dateTo,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onFromChanged: (value) => setState(() => _dateFrom = value),
            onToChanged: (value) => setState(() => _dateTo = value),
          ),
          gap,
        ],
      ),
    );
  }
}
