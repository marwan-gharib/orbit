import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/core/animations/state/app_animated_switcher.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/features/hr_dashboard/presentation/cubits/hr_dashboard/hr_dashboard_cubit.dart';
import 'package:orbit/features/hr_dashboard/presentation/cubits/hr_dashboard/hr_dashboard_state.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/hr_dashboard_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/skeleton/hr_dashboard_skeleton.dart';

/// The HR dashboard tab: a skeleton shaped like the dashboard while loading,
/// then the figures, or a retryable error. The [HrDashboardCubit] is provided
/// (and loaded) by the route that builds the HR shell (DI-4).
class HrDashboardTab extends StatelessWidget {
  const HrDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HrDashboardCubit, HrDashboardState>(
      builder: (context, state) => AppAnimatedSwitcher(
        child: switch (state) {
          HrDashboardLoading() => const HrDashboardSkeleton(
            key: ValueKey('loading'),
          ),
          HrDashboardError(:final failure) => Center(
            key: const ValueKey('error'),
            child: Padding(
              padding: EdgeInsetsDirectional.all(AppSpacing.xl),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: context.t.hr.dashboard.retry,
                  onPressed: () => context.read<HrDashboardCubit>().load(),
                ),
              ),
            ),
          ),
          HrDashboardSuccess(
            :final overview,
            :final filter,
            :final isRefreshing,
            :final refreshFailure,
          ) =>
            HrDashboardView(
              key: const ValueKey('content'),
              overview: overview,
              filter: filter,
              isRefreshing: isRefreshing,
              refreshFailure: refreshFailure,
              onRefresh: () => context.read<HrDashboardCubit>().refresh(),
              onFilterChanged: (f) =>
                  context.read<HrDashboardCubit>().applyFilter(f),
            ),
        },
      ),
    );
  }
}
