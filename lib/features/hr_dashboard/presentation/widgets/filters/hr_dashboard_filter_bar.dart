import 'package:flutter/material.dart';
import 'package:orbit/core/animations/selection/selection.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/list_filter_button.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_selector.dart';

/// Period chips (6 or 12 months) and the button that opens the other
/// filters, with a badge counting how many are set.
class HrDashboardFilterBar extends StatelessWidget {
  const HrDashboardFilterBar({
    super.key,
    required this.filter,
    required this.shownRangeMonths,
    required this.onRangeChanged,
    required this.onOpenFilters,
  });

  final DashboardFilter filter;

  /// The period of the figures on screen (the server default when no
  /// period was chosen).
  final int shownRangeMonths;
  final ValueChanged<int> onRangeChanged;
  final VoidCallback onOpenFilters;

  /// Filters set in the sheet (the period lives in the chips).
  static int sheetCount(DashboardFilter filter) => [
    filter.branchId,
    filter.date,
    filter.days,
    filter.currency,
  ].nonNulls.length;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard.filters;
    final selected = shownRangeMonths == 6 ? 6 : 12;

    return Row(
      children: [
        Expanded(
          child: ViewSelector<int>(
            selected: selected,
            onChanged: onRangeChanged,
            items: [
              ChipItem(
                value: 6,
                label: t.months6,
                icon: Icons.calendar_view_month_rounded,
              ),
              ChipItem(
                value: 12,
                label: t.months12,
                icon: Icons.date_range_rounded,
              ),
            ],
          ),
        ),
        SizedBox(width: AppSpacing.md),
        ListFilterButton(
          activeCount: sheetCount(filter),
          tooltip: context.t.hr.common.filtersButton,
          onPressed: onOpenFilters,
        ),
      ],
    );
  }
}
