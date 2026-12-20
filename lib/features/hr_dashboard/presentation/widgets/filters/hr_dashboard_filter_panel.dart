import 'package:flutter/material.dart';
import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_selector.dart';

/// One branch the dashboard can be narrowed to.
typedef DashboardBranchOption = ({int id, String label});

/// The two dashboard filters, always visible at the top: the period (6 or 12
/// months) and the branch (all branches or one). A summary line follows the
/// choice with a cross-fade.
class HrDashboardFilterPanel extends StatelessWidget {
  const HrDashboardFilterPanel({
    super.key,
    required this.filter,
    required this.shownRangeMonths,
    required this.branches,
    required this.onChanged,
  });

  final DashboardFilter filter;

  /// The period of the figures on screen (the server default when none was
  /// chosen).
  final int shownRangeMonths;
  final List<DashboardBranchOption> branches;
  final ValueChanged<DashboardFilter> onChanged;

  /// Chip value standing for "every branch" (real branch ids start at 1).
  static const int _allBranches = 0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final t = context.t.hr.dashboard.filters;
    final period = shownRangeMonths == 6 ? 6 : 12;
    final branchId = filter.branchId;
    String? branchLabel;
    for (final b in branches) {
      if (b.id == branchId) branchLabel = b.label;
    }
    final summary = t.summary(
      period: period == 6 ? t.months6 : t.months12,
      branch: branchLabel ?? t.allBranches,
    );

    Widget label(String text) => Padding(
      padding: EdgeInsetsDirectional.only(bottom: AppSpacing.xs),
      child: Text(
        text,
        style: textStyles.labelMedium.copyWith(color: colors.textSecondary),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.borderXl,
        border: Border.all(color: colors.border),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [
            colors.primaryContainer.withValues(alpha: 0.55),
            colors.surface,
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(HrDashboardLayout.cardPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: HrDashboardLayout.kpiIconBox,
                  height: HrDashboardLayout.kpiIconBox,
                  decoration: BoxDecoration(
                    color: colors.primary.withValues(alpha: 0.16),
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: Icon(
                    Icons.tune_rounded,
                    size: HrDashboardLayout.kpiIconSize,
                    color: colors.primary,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t.title,
                        style: textStyles.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      AppAnimatedSwitcher(
                        child: Text(
                          summary,
                          key: ValueKey(summary),
                          style: textStyles.bodySmall.copyWith(
                            color: colors.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            label(t.period),
            ViewSelector<int>(
              selected: period,
              onChanged: (months) => onChanged(
                DashboardFilter(rangeMonths: months, branchId: branchId),
              ),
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
            AnimatedVisibility(
              visible: branches.isNotEmpty,
              child: Padding(
                padding: EdgeInsetsDirectional.only(top: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    label(t.branch),
                    if (branches.isNotEmpty)
                      ViewSelector<int>(
                        selected: branchId ?? _allBranches,
                        onChanged: (id) => onChanged(
                          DashboardFilter(
                            rangeMonths: filter.rangeMonths,
                            branchId: id == _allBranches ? null : id,
                          ),
                        ),
                        items: [
                          ChipItem(
                            value: _allBranches,
                            label: t.allBranches,
                            icon: Icons.apartment_rounded,
                          ),
                          for (final b in branches)
                            ChipItem(
                              value: b.id,
                              label: b.label,
                              icon: Icons.location_on_outlined,
                            ),
                        ],
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
