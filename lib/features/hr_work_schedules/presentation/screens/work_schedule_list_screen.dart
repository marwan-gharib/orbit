import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/core/widgets/lists/synced_search_field.dart';
import 'package:orbit/features/hr_work_schedules/domain/entities/work_schedule_entity.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/work_schedules_filter.dart';
import 'package:orbit/features/hr_work_schedules/presentation/blocs/work_schedule_list/work_schedule_list_bloc.dart';
import 'package:orbit/features/hr_work_schedules/presentation/mappers/work_schedule_active_filters.dart';
import 'package:orbit/features/hr_work_schedules/presentation/mappers/work_schedule_view_mapper.dart';
import 'package:orbit/features/hr_work_schedules/presentation/widgets/work_schedule_card.dart';
import 'package:orbit/features/hr_work_schedules/presentation/widgets/work_schedule_card_skeleton.dart';

/// Work schedules: search as you type, filters, removable chips and the
/// paginated list.
class WorkScheduleListScreen extends StatelessWidget {
  const WorkScheduleListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.workSchedules;
    final bloc = context.read<WorkScheduleListBloc>();
    void change(WorkSchedulesFilter filter) =>
        bloc.add(PagedListFilterChanged<WorkSchedulesFilter>(filter));

    return BlocBuilder<
      WorkScheduleListBloc,
      PagedListState<WorkScheduleEntity>
    >(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered = filter.search != null || filter.isActive != null;
        void clearAll() => change(const WorkSchedulesFilter());

        return ListScreenLayout(
          title: l.title,
          header: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SyncedSearchField(
                value: filter.search,
                hint: l.searchLabel,
                clearTooltip: t.hr.common.searchClear,
                onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
                submitOnly: false,
              ),
              SizedBox(height: AppSpacing.sm),
              AnimatedChipSelector<bool?>(
                selectedValue: filter.isActive,
                onChanged: (value) =>
                    change(filter.copyWith(isActive: () => value)),
                scrollable: true,
                items: [
                  ChipItem(
                    value: null,
                    label: t.hr.common.all,
                    icon: Icons.apps_rounded,
                  ),
                  ChipItem(
                    value: true,
                    label: l.quickActive,
                    icon: Icons.check_circle_outline_rounded,
                  ),
                  ChipItem(
                    value: false,
                    label: l.quickInactive,
                    icon: Icons.pause_circle_outline_rounded,
                  ),
                ],
              ),
            ],
          ),
          activeFilters: ActiveFilterChips(
            filters: WorkScheduleActiveFilters.of(filter, t, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<WorkScheduleEntity>(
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
            emptyIcon: Icons.calendar_view_week_rounded,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const WorkScheduleCardSkeleton(),
            itemBuilder: (context, item, _) => WorkScheduleCard(
              workSchedule: WorkScheduleViewMapper.map(item, t),
              onTap: () =>
                  context.push(HrRouteLocations.workScheduleDetails(item.id)),
            ),
          ),
        );
      },
    );
  }
}
