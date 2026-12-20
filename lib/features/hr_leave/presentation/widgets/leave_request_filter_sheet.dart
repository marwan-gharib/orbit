import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';

/// Filter sheet of the leave request list; returns the new filter when applied.
class LeaveRequestFilterSheet extends StatefulWidget {
  const LeaveRequestFilterSheet({required this.filter, super.key});

  final LeaveRequestsFilter filter;

  @override
  State<LeaveRequestFilterSheet> createState() =>
      _LeaveRequestFilterSheetState();
}

class _LeaveRequestFilterSheetState extends State<LeaveRequestFilterSheet> {
  late DateTime? _dateFrom = widget.filter.dateFrom;
  late DateTime? _dateTo = widget.filter.dateTo;

  void _apply() => context.pop(
    widget.filter.copyWith(dateFrom: () => _dateFrom, dateTo: () => _dateTo),
  );

  void _reset() => setState(() {
    _dateFrom = null;
    _dateTo = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.leave.filter;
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
