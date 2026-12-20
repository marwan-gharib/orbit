import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/core/widgets/lists/synced_search_field.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_entity.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_enums.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/recruitment_jobs_filter.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/blocs/recruitment_job_list/recruitment_job_list_bloc.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/mappers/recruitment_job_active_filters.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/mappers/recruitment_job_labels.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/mappers/recruitment_job_view_mapper.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/widgets/recruitment_job_card.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/widgets/recruitment_job_card_skeleton.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/widgets/recruitment_job_detail_sheet.dart';

/// Recruitment jobs: search as you type, filters, removable chips and the
/// paginated list.
class RecruitmentJobListScreen extends StatelessWidget {
  const RecruitmentJobListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.recruitmentJobs;
    final bloc = context.read<RecruitmentJobListBloc>();
    void change(RecruitmentJobsFilter filter) =>
        bloc.add(PagedListFilterChanged<RecruitmentJobsFilter>(filter));

    return BlocBuilder<
      RecruitmentJobListBloc,
      PagedListState<RecruitmentJobEntity>
    >(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered = filter.search != null || filter.status != null;
        void clearAll() => change(const RecruitmentJobsFilter());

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
              AnimatedChipSelector<RecruitmentJobStatus?>(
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
                  for (final value in RecruitmentJobStatus.values)
                    if (value != RecruitmentJobStatus.unknown)
                      ChipItem(
                        value: value,
                        label: RecruitmentJobLabels.status(value, t),
                      ),
                ],
              ),
            ],
          ),
          activeFilters: ActiveFilterChips(
            filters: RecruitmentJobActiveFilters.of(filter, t, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<RecruitmentJobEntity>(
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
            emptyIcon: Icons.campaign_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const RecruitmentJobCardSkeleton(),
            itemBuilder: (context, item, _) {
              final recruitmentJob = RecruitmentJobViewMapper.map(item, t);
              return RecruitmentJobCard(
                recruitmentJob: recruitmentJob,
                onTap: () => RecruitmentJobDetailSheet.show(
                  context,
                  recruitmentJob: recruitmentJob,
                  footer: Builder(
                    builder: (sheetContext) => AppButton.filled(
                      label: l.viewApplicants,
                      icon: const Icon(Icons.people_alt_outlined),
                      onPressed: () {
                        sheetContext.pop();
                        context.push(
                          HrRouteLocations.applicants(
                            jobId: item.id,
                            jobTitle: item.title,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
