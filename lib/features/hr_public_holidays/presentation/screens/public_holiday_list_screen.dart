import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/list_search_filter_bar.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/public_holidays_filter.dart';
import 'package:orbit/features/hr_public_holidays/presentation/blocs/public_holiday_list/public_holiday_list_bloc.dart';
import 'package:orbit/features/hr_public_holidays/presentation/mappers/public_holiday_active_filters.dart';
import 'package:orbit/features/hr_public_holidays/presentation/mappers/public_holiday_view_mapper.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_card.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_card_skeleton.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_filter_sheet.dart';

/// Public holidays: search as you type, filters, removable chips and the
/// paginated list.
class PublicHolidayListScreen extends StatelessWidget {
  const PublicHolidayListScreen({super.key});

  Future<void> _openFilters(
    BuildContext context,
    PublicHolidayListBloc bloc,
  ) async {
    final result = await AppBottomSheet.show<PublicHolidaysFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => PublicHolidayFilterSheet(filter: bloc.filter),
    );
    if (result != null) {
      bloc.add(PagedListFilterChanged<PublicHolidaysFilter>(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.publicHolidays;
    final bloc = context.read<PublicHolidayListBloc>();
    void change(PublicHolidaysFilter filter) =>
        bloc.add(PagedListFilterChanged<PublicHolidaysFilter>(filter));

    return BlocBuilder<
      PublicHolidayListBloc,
      PagedListState<PublicHolidayEntity>
    >(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered =
            filter.search != null ||
            filter.isRecurring != null ||
            filter.dateFrom != null ||
            filter.dateTo != null;
        void clearAll() => change(const PublicHolidaysFilter());

        return ListScreenLayout(
          title: l.title,
          actions: [
            IconButton(
              tooltip: l.yearView.openTooltip,
              icon: const Icon(Icons.calendar_month_rounded),
              onPressed: () => context.push(
                HrRouteLocations.publicHolidaysYear(DateTime.now().year),
              ),
            ),
          ],
          header: ListSearchFilterBar(
            searchValue: filter.search,
            searchHint: l.searchLabel,
            clearSearchTooltip: t.hr.common.searchClear,
            submitOnly: false,
            onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
            filterCount: PublicHolidayActiveFilters.sheetCount(filter),
            filterTooltip: t.hr.common.filtersButton,
            onOpenFilters: () => _openFilters(context, bloc),
          ),
          activeFilters: ActiveFilterChips(
            filters: PublicHolidayActiveFilters.of(filter, t, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<PublicHolidayEntity>(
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
            emptyIcon: Icons.celebration_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const PublicHolidayCardSkeleton(),
            itemBuilder: (context, item, _) => PublicHolidayCard(
              publicHoliday: PublicHolidayViewMapper.map(item, t),
              onTap: () =>
                  context.push(HrRouteLocations.publicHolidayDetails(item.id)),
            ),
          ),
        );
      },
    );
  }
}
