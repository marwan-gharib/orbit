import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_entity.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';
import 'package:orbit/features/hr_payrolls/domain/params/payrolls_filter.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_list/payroll_list_cubit.dart';
import 'package:orbit/features/hr_payrolls/presentation/mappers/payroll_active_filters.dart';
import 'package:orbit/features/hr_payrolls/presentation/mappers/payroll_labels.dart';
import 'package:orbit/features/hr_payrolls/presentation/mappers/payroll_view_mapper.dart';
import 'package:orbit/features/hr_payrolls/presentation/widgets/payroll_card.dart';
import 'package:orbit/features/hr_payrolls/presentation/widgets/payroll_card_skeleton.dart';

/// Payrolls: filters, removable chips and the
/// paginated list.
class PayrollListScreen extends StatelessWidget {
  const PayrollListScreen({this.employeeName, super.key});

  /// Display name for the chip of the employee the route scoped the list to.
  final String? employeeName;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.payrolls;
    final cubit = context.read<PayrollListCubit>();
    void change(PayrollsFilter filter) => cubit.applyFilter(filter);

    return BlocBuilder<PayrollListCubit, PagedListState<PayrollEntity>>(
      builder: (context, state) {
        final filter = cubit.filter;
        final isFiltered = filter.status != null || filter.employeeId != null;
        void clearAll() => change(const PayrollsFilter());

        return ListScreenLayout(
          title: l.title,
          header: AnimatedChipSelector<PayrollStatus?>(
            selectedValue: filter.status,
            onChanged: (value) => change(filter.copyWith(status: () => value)),
            scrollable: true,
            items: [
              ChipItem(
                value: null,
                label: t.hr.common.all,
                icon: Icons.apps_rounded,
              ),
              for (final value in PayrollStatus.values)
                if (value != PayrollStatus.unknown)
                  ChipItem(value: value, label: PayrollLabels.status(value, t)),
            ],
          ),
          activeFilters: ActiveFilterChips(
            filters: PayrollActiveFilters.of(filter, t, employeeName, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<PayrollEntity>(
            state: state,
            isFiltered: isFiltered,
            clearFiltersLabel: t.hr.common.clearFilters,
            onClearFilters: clearAll,
            emptyTitle: isFiltered
                ? t.hr.common.filteredEmptyTitle
                : l.emptyTitle,
            emptyMessage: isFiltered
                ? t.hr.common.filteredEmptyMessage
                : l.emptyMessage,
            emptyIcon: Icons.receipt_long_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const PayrollCardSkeleton(),
            itemBuilder: (context, item, _) => PayrollCard(
              payroll: PayrollViewMapper.map(item, t),
              onTap: () =>
                  context.push(HrRouteLocations.payrollDetails(item.id)),
            ),
          ),
        );
      },
    );
  }
}
