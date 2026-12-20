import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';
import 'package:orbit/core/widgets/lists/filter_choice_group.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';

/// Filter sheet of the appraisal list; returns the new filter when applied.
class AppraisalFilterSheet extends StatefulWidget {
  const AppraisalFilterSheet({required this.filter, super.key});

  final AppraisalsFilter filter;

  @override
  State<AppraisalFilterSheet> createState() => _AppraisalFilterSheetState();
}

class _AppraisalFilterSheetState extends State<AppraisalFilterSheet> {
  late int? _rating = widget.filter.rating;

  void _apply() => context.pop(widget.filter.copyWith(rating: () => _rating));

  void _reset() => setState(() {
    _rating = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.appraisals.filter;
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
          FilterChoiceGroup<int>(
            label: l.rating,
            selected: _rating,
            onChanged: (value) => setState(() => _rating = value),
            choices: [
              for (final value in const [1, 2, 3, 4, 5])
                FilterChoice(
                  value: value,
                  label: l.ratingOption(n: value),
                ),
            ],
          ),
          gap,
        ],
      ),
    );
  }
}
