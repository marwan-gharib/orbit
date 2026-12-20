import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_applicants/domain/params/applicants_filter.dart';

/// Filter sheet of the applicant list; returns the new filter when applied.
class ApplicantFilterSheet extends StatefulWidget {
  const ApplicantFilterSheet({required this.filter, super.key});

  final ApplicantsFilter filter;

  @override
  State<ApplicantFilterSheet> createState() => _ApplicantFilterSheetState();
}

class _ApplicantFilterSheetState extends State<ApplicantFilterSheet> {
  late DateTime? _interviewFrom = widget.filter.interviewFrom;
  late DateTime? _interviewTo = widget.filter.interviewTo;

  void _apply() => context.pop(
    widget.filter.copyWith(
      interviewFrom: () => _interviewFrom,
      interviewTo: () => _interviewTo,
    ),
  );

  void _reset() => setState(() {
    _interviewFrom = null;
    _interviewTo = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.applicants.filter;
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
            fromLabel: l.interviewFrom,
            toLabel: l.interviewTo,
            from: _interviewFrom,
            to: _interviewTo,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onFromChanged: (value) => setState(() => _interviewFrom = value),
            onToChanged: (value) => setState(() => _interviewTo = value),
          ),
          gap,
        ],
      ),
    );
  }
}
