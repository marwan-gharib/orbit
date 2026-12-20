import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/empty_state.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_balances/leave_balances_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_balances/leave_balances_state.dart';
import 'package:orbit/features/hr_leave/presentation/mappers/leave_balance_view_mapper.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_balance_card.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_balance_card_skeleton.dart';

/// The signed-in employee's leave balances: skeleton, cards, empty note or
/// an error with retry. Pull down to reload.
class LeaveBalancesScreen extends StatelessWidget {
  const LeaveBalancesScreen({super.key});

  static const int _skeletonCount = 4;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.leave.balances;
    final cubit = context.read<LeaveBalancesCubit>();
    Future<void> reload() => cubit.load(const LeaveBalancesParams());

    return DetailsScreenLayout(
      title: l.title,
      child: BlocBuilder<LeaveBalancesCubit, LeaveBalancesState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            LeaveBalancesInitial() || LeaveBalancesLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: l.loadingLabel,
              child: ExcludeSemantics(
                child: ShimmerScope(
                  child: ListView.separated(
                    primary: false,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: AppSpacing.page,
                    itemCount: _skeletonCount,
                    separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
                    itemBuilder: (_, _) => const LeaveBalanceCardSkeleton(),
                  ),
                ),
              ),
            ),
            LeaveBalancesSuccess(:final balances) => RefreshIndicator(
              key: const ValueKey<int>(1),
              onRefresh: reload,
              child: ListView.separated(
                primary: false,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: AppSpacing.page,
                itemCount: balances.length,
                separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
                itemBuilder: (context, index) => StaggeredListItem(
                  index: index,
                  child: LeaveBalanceCard(
                    balance: LeaveBalanceViewMapper.map(balances[index], t),
                  ),
                ),
              ),
            ),
            LeaveBalancesEmpty() => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: EmptyState(
                title: l.emptyTitle,
                message: l.emptyMessage,
                icon: Icons.account_balance_wallet_outlined,
              ),
            ),
            LeaveBalancesError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(3),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (label: t.hr.common.retry, onPressed: reload),
              ),
            ),
          },
        ),
      ),
    );
  }
}
