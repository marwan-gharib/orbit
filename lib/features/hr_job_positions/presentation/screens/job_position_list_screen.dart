import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_job_positions/domain/entities/job_position_entity.dart';
import 'package:orbit/features/hr_job_positions/domain/params/job_positions_filter.dart';
import 'package:orbit/features/hr_job_positions/presentation/cubits/job_position_list/job_position_list_cubit.dart';
import 'package:orbit/features/hr_job_positions/presentation/mappers/job_position_active_filters.dart';
import 'package:orbit/features/hr_job_positions/presentation/mappers/job_position_view_mapper.dart';
import 'package:orbit/features/hr_job_positions/presentation/widgets/job_position_card.dart';
import 'package:orbit/features/hr_job_positions/presentation/widgets/job_position_card_skeleton.dart';
import 'package:orbit/features/hr_job_positions/presentation/widgets/job_position_detail_sheet.dart';

/// Job positions: filters, removable chips and the
/// paginated list.
class JobPositionListScreen extends StatelessWidget {
  const JobPositionListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.jobPositions;
    final cubit = context.read<JobPositionListCubit>();
    void change(JobPositionsFilter filter) => cubit.applyFilter(filter);

    return BlocBuilder<JobPositionListCubit, PagedListState<JobPositionEntity>>(
      builder: (context, state) {
        final filter = cubit.filter;
        final isFiltered = filter.isActive != null;
        void clearAll() => change(const JobPositionsFilter());

        return ListScreenLayout(
          title: l.title,
          header: AnimatedChipSelector<bool?>(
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
          activeFilters: ActiveFilterChips(
            filters: JobPositionActiveFilters.of(filter, t, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<JobPositionEntity>(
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
            emptyIcon: Icons.work_outline_rounded,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const JobPositionCardSkeleton(),
            itemBuilder: (context, item, _) {
              final jobPosition = JobPositionViewMapper.map(item, t);
              return JobPositionCard(
                jobPosition: jobPosition,
                onTap: () => JobPositionDetailSheet.show(
                  context,
                  jobPosition: jobPosition,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
