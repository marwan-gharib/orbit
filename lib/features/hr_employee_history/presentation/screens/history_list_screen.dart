import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/list_search_filter_bar.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/domain/params/employee_history_filter.dart';
import 'package:orbit/features/hr_employee_history/presentation/blocs/employee_history_list/employee_history_list_bloc.dart';
import 'package:orbit/features/hr_employee_history/presentation/mappers/history_active_filters.dart';
import 'package:orbit/features/hr_employee_history/presentation/mappers/history_view_mapper.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_card.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_card_skeleton.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_filter_sheet.dart';

/// Career history: search as you type, filters, removable chips and the
/// paginated list. Tapping an entry opens it.
class HistoryListScreen extends StatelessWidget {
  const HistoryListScreen({this.employeeName, super.key});

  /// Display name for the chip of the employee the route scoped the list to.
  final String? employeeName;

  Future<void> _openFilters(
    BuildContext context,
    EmployeeHistoryListBloc bloc,
  ) async {
    final result = await AppBottomSheet.show<EmployeeHistoryFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => HistoryFilterSheet(filter: bloc.filter),
    );
    if (result != null) {
      bloc.add(PagedListFilterChanged<EmployeeHistoryFilter>(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.history;
    final colors = context.colors;
    final bloc = context.read<EmployeeHistoryListBloc>();

    void change(EmployeeHistoryFilter filter) =>
        bloc.add(PagedListFilterChanged<EmployeeHistoryFilter>(filter));

    return BlocBuilder<
      EmployeeHistoryListBloc,
      PagedListState<HistoryEntryEntity>
    >(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered = filter != const EmployeeHistoryFilter();
        void clearAll() => change(const EmployeeHistoryFilter());

        return ListScreenLayout(
          title: l.title,
          header: ListSearchFilterBar(
            searchValue: filter.search,
            searchHint: l.searchLabel,
            clearSearchTooltip: t.hr.common.searchClear,
            submitOnly: false,
            onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
            filterCount: HistoryActiveFilters.sheetCount(filter),
            filterTooltip: t.hr.common.filtersButton,
            onOpenFilters: () => _openFilters(context, bloc),
          ),
          activeFilters: ActiveFilterChips(
            filters: HistoryActiveFilters.of(filter, t, employeeName, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<HistoryEntryEntity>(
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
            emptyIcon: Icons.history_toggle_off_rounded,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const HistoryCardSkeleton(),
            itemBuilder: (context, entry, _) => HistoryCard(
              entry: HistoryViewMapper.map(entry, t, colors),
              onTap: () =>
                  context.push(HrRouteLocations.historyDetails(entry.id)),
            ),
          ),
        );
      },
    );
  }
}
