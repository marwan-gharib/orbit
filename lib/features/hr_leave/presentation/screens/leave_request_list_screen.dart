import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/list_search_filter_bar.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';
import 'package:orbit/features/hr_leave/presentation/blocs/leave_request_list/leave_request_list_bloc.dart';
import 'package:orbit/features/hr_leave/presentation/mappers/leave_request_active_filters.dart';
import 'package:orbit/features/hr_leave/presentation/mappers/leave_request_labels.dart';
import 'package:orbit/features/hr_leave/presentation/mappers/leave_request_view_mapper.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_request_card.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_request_card_skeleton.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_request_filter_sheet.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_scope_selector.dart';

/// Leave requests: search as you type, filters, removable chips and the
/// paginated list.
class LeaveRequestListScreen extends StatelessWidget {
  const LeaveRequestListScreen({this.employeeName, super.key});

  /// Display name for the chip of the employee the route scoped the list to.
  final String? employeeName;

  Future<void> _openFilters(
    BuildContext context,
    LeaveRequestListBloc bloc,
  ) async {
    final result = await AppBottomSheet.show<LeaveRequestsFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => LeaveRequestFilterSheet(filter: bloc.filter),
    );
    if (result != null) {
      bloc.add(PagedListFilterChanged<LeaveRequestsFilter>(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.leave;
    final bloc = context.read<LeaveRequestListBloc>();
    void change(LeaveRequestsFilter filter) =>
        bloc.add(PagedListFilterChanged<LeaveRequestsFilter>(filter));

    return BlocBuilder<
      LeaveRequestListBloc,
      PagedListState<LeaveRequestEntity>
    >(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered =
            filter.search != null ||
            filter.dateFrom != null ||
            filter.dateTo != null ||
            filter.status != null ||
            filter.employeeId != null ||
            filter.mineOnly != null ||
            filter.toReviewOnly != null;
        void clearAll() => change(const LeaveRequestsFilter());

        return ListScreenLayout(
          title: l.title,
          actions: [
            IconButton(
              tooltip: l.balances.openTooltip,
              icon: const Icon(Icons.account_balance_wallet_outlined),
              onPressed: () => context.push(RoutePaths.hrLeaveBalances),
            ),
          ],
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () =>
                context.push<bool>(RoutePaths.hrLeaveNew).then((created) {
                  if (created == true) {
                    bloc.add(const PagedListRefreshRequested());
                  }
                }),
            icon: const Icon(Icons.add_rounded),
            label: Text(l.form.newRequest),
          ),
          header: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LeaveScopeSelector(filter: filter, onChanged: change),
              SizedBox(height: AppSpacing.sm),
              ListSearchFilterBar(
                searchValue: filter.search,
                searchHint: l.searchLabel,
                clearSearchTooltip: t.hr.common.searchClear,
                submitOnly: false,
                onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
                filterCount: LeaveRequestActiveFilters.sheetCount(filter),
                filterTooltip: t.hr.common.filtersButton,
                onOpenFilters: () => _openFilters(context, bloc),
              ),
              SizedBox(height: AppSpacing.sm),
              AnimatedChipSelector<LeaveStatus?>(
                selectedValue: filter.status,
                onChanged: (value) =>
                    change(filter.copyWith(status: () => value)),
                scrollable: true,
                items: [
                  ChipItem(
                    value: null,
                    label: t.hr.common.all,
                    icon: Icons.apps_rounded,
                  ),
                  for (final value in LeaveStatus.values)
                    if (value != LeaveStatus.unknown)
                      ChipItem(
                        value: value,
                        label: LeaveRequestLabels.status(value, t),
                      ),
                ],
              ),
            ],
          ),
          activeFilters: ActiveFilterChips(
            filters: LeaveRequestActiveFilters.of(
              filter,
              t,
              employeeName,
              change,
            ),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<LeaveRequestEntity>(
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
            emptyIcon: Icons.beach_access_outlined,
            bottomPadding: Responsive.adapt(96),
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const LeaveRequestCardSkeleton(),
            itemBuilder: (context, item, _) => LeaveRequestCard(
              leaveRequest: LeaveRequestViewMapper.map(item, t),
              onTap: () => context
                  .push<bool>(HrRouteLocations.leaveDetails(item.id))
                  .then((changed) {
                    if (changed == true) {
                      bloc.add(const PagedListRefreshRequested());
                    }
                  }),
            ),
          ),
        );
      },
    );
  }
}
