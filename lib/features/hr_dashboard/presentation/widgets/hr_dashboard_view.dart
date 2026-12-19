import 'package:flutter/material.dart';
import 'package:orbit/core/animations/loading/animated_progress_bar.dart';
import 'package:orbit/core/animations/staggered/staggered_list_item.dart';
import 'package:orbit/core/animations/state/animated_visibility.dart';
import 'package:orbit/core/animations/overlays/app_bottom_sheet.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/widgets/empty_state.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_branches.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_attendance_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_attention_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_departments_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_hero_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_hires_exits_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_kpi_grid.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_kpi_trends_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_payroll_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_pipeline_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/hr_workforce_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/filters/hr_dashboard_filter_bar.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/filters/hr_dashboard_filter_sheet.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/hr_dashboard_refresh_notice.dart';

/// The dashboard content: filters, pull-to-refresh, a thin progress line
/// while a reload runs, and the cards entering one after another.
class HrDashboardView extends StatefulWidget {
  const HrDashboardView({
    super.key,
    required this.overview,
    required this.filter,
    required this.isRefreshing,
    required this.refreshFailure,
    required this.onRefresh,
    required this.onFilterChanged,
  });

  final DashboardOverviewEntity overview;
  final DashboardFilter filter;
  final bool isRefreshing;
  final Failure? refreshFailure;
  final Future<void> Function() onRefresh;
  final ValueChanged<DashboardFilter> onFilterChanged;

  @override
  State<HrDashboardView> createState() => _HrDashboardViewState();
}

class _HrDashboardViewState extends State<HrDashboardView> {
  Failure? _dismissed;
  List<DashboardBranchOption> _branches = const [];

  @override
  void initState() {
    super.initState();
    _captureBranches();
  }

  @override
  void didUpdateWidget(HrDashboardView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _captureBranches();
  }

  /// The branch list comes from the all-branches overview; once one branch
  /// is selected the breakdown only lists that branch, so keep the old list.
  void _captureBranches() {
    if (!coversAllBranches(widget.overview.branchId)) return;
    _branches = branchOptions(widget.overview.workforceMix.branch);
  }

  Future<void> _openFilters() async {
    final result = await AppBottomSheet.show<DashboardFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) =>
          HrDashboardFilterSheet(filter: widget.filter, branches: _branches),
    );
    if (result != null) widget.onFilterChanged(result);
  }

  @override
  Widget build(BuildContext context) {
    final overview = widget.overview;
    final failure = widget.refreshFailure;
    final showNotice = failure != null && failure != _dismissed;

    final sections = <Widget>[
      HrDashboardFilterBar(
        filter: widget.filter,
        shownRangeMonths: overview.rangeMonths,
        onRangeChanged: (months) => widget.onFilterChanged(
          DashboardFilter(
            rangeMonths: months,
            days: widget.filter.days,
            branchId: widget.filter.branchId,
            date: widget.filter.date,
            currency: widget.filter.currency,
          ),
        ),
        onOpenFilters: _openFilters,
      ),
      if (hasNoDashboardData(overview))
        Padding(
          padding: EdgeInsetsDirectional.only(top: AppSpacing.xl),
          child: EmptyState(
            title: context.t.hr.dashboard.empty.title,
            message: context.t.hr.dashboard.empty.message,
            icon: Icons.dashboard_customize_rounded,
          ),
        )
      else ...[
        HrHeroCard(overview: overview),
        HrKpiGrid(overview: overview),
        HrKpiTrendsCard(overview: overview),
        HrAttendanceCard(overview: overview),
        HrAttentionCard(attention: overview.attention),
        HrHiresExitsCard(overview: overview),
        HrWorkforceCard(overview: overview),
        HrDepartmentsCard(overview: overview),
        HrPayrollCard(overview: overview),
        HrPipelineCard(overview: overview),
      ],
    ];

    return RefreshIndicator(
      color: context.colors.primary,
      backgroundColor: context.colors.surface,
      onRefresh: widget.onRefresh,
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: AnimatedVisibility(
              visible: widget.isRefreshing,
              child: const AnimatedProgressBar(),
            ),
          ),
          SliverPadding(
            padding: EdgeInsetsDirectional.only(
              start: HrDashboardLayout.pageGap,
              end: HrDashboardLayout.pageGap,
              top: AppSpacing.sm,
              bottom: HrDashboardLayout.listBottomPadding,
            ),
            sliver: SliverToBoxAdapter(
              child: Align(
                alignment: AlignmentDirectional.topCenter,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: HrDashboardLayout.maxContentWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AnimatedVisibility(
                        visible: showNotice,
                        child: Padding(
                          padding: EdgeInsetsDirectional.only(
                            bottom: HrDashboardLayout.pageGap,
                          ),
                          child: HrDashboardRefreshNotice(
                            onDismiss: () =>
                                setState(() => _dismissed = failure),
                          ),
                        ),
                      ),
                      for (final (i, section) in sections.indexed)
                        Padding(
                          padding: EdgeInsetsDirectional.only(
                            bottom: HrDashboardLayout.pageGap,
                          ),
                          child: StaggeredListItem(
                            index: i.clamp(0, HrDashboardLayout.staggerCap),
                            child: section,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
