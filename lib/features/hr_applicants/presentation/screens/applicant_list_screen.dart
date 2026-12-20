import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/list_search_filter_bar.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_entity.dart';
import 'package:orbit/features/hr_applicants/domain/entities/applicant_enums.dart';
import 'package:orbit/features/hr_applicants/domain/params/applicants_filter.dart';
import 'package:orbit/features/hr_applicants/presentation/blocs/applicant_list/applicant_list_bloc.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_cubit.dart';
import 'package:orbit/features/hr_applicants/presentation/mappers/applicant_active_filters.dart';
import 'package:orbit/features/hr_applicants/presentation/mappers/applicant_labels.dart';
import 'package:orbit/features/hr_applicants/presentation/mappers/applicant_view_mapper.dart';
import 'package:orbit/features/hr_applicants/presentation/widgets/applicant_card.dart';
import 'package:orbit/features/hr_applicants/presentation/widgets/applicant_card_skeleton.dart';
import 'package:orbit/features/hr_applicants/presentation/widgets/applicant_cv_action.dart';
import 'package:orbit/features/hr_applicants/presentation/widgets/applicant_cv_listener.dart';
import 'package:orbit/features/hr_applicants/presentation/widgets/applicant_detail_sheet.dart';
import 'package:orbit/features/hr_applicants/presentation/widgets/applicant_filter_sheet.dart';

/// Applicants: search as you type, filters, removable chips and the
/// paginated list.
class ApplicantListScreen extends StatelessWidget {
  const ApplicantListScreen({this.jobId, this.jobTitle, super.key});

  /// Job the route scoped the list to, and its name for the filter chip.
  final int? jobId;
  final String? jobTitle;

  Future<void> _openFilters(
    BuildContext context,
    ApplicantListBloc bloc,
  ) async {
    final result = await AppBottomSheet.show<ApplicantsFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ApplicantFilterSheet(filter: bloc.filter),
    );
    if (result != null) {
      bloc.add(PagedListFilterChanged<ApplicantsFilter>(result));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.applicants;
    final bloc = context.read<ApplicantListBloc>();
    void change(ApplicantsFilter filter) =>
        bloc.add(PagedListFilterChanged<ApplicantsFilter>(filter));

    return ApplicantCvListener(
      child: BlocBuilder<ApplicantListBloc, PagedListState<ApplicantEntity>>(
        builder: (context, state) {
          final filter = bloc.filter;
          final isFiltered =
              filter.search != null ||
              filter.interviewFrom != null ||
              filter.interviewTo != null ||
              filter.stage != null ||
              filter.jobId != null;
          void clearAll() => change(const ApplicantsFilter());

          return ListScreenLayout(
            title: l.title,
            header: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ListSearchFilterBar(
                  searchValue: filter.search,
                  searchHint: l.searchLabel,
                  clearSearchTooltip: t.hr.common.searchClear,
                  submitOnly: false,
                  onSearch: (text) => bloc.add(PagedListSearchChanged(text)),
                  filterCount: ApplicantActiveFilters.sheetCount(filter),
                  filterTooltip: t.hr.common.filtersButton,
                  onOpenFilters: () => _openFilters(context, bloc),
                ),
                SizedBox(height: AppSpacing.sm),
                AnimatedChipSelector<ApplicantStage?>(
                  selectedValue: filter.stage,
                  onChanged: (value) =>
                      change(filter.copyWith(stage: () => value)),
                  scrollable: true,
                  items: [
                    ChipItem(
                      value: null,
                      label: t.hr.common.all,
                      icon: Icons.apps_rounded,
                    ),
                    for (final value in ApplicantStage.values)
                      if (value != ApplicantStage.unknown)
                        ChipItem(
                          value: value,
                          label: ApplicantLabels.stage(value, t),
                        ),
                  ],
                ),
              ],
            ),
            activeFilters: ActiveFilterChips(
              filters: ApplicantActiveFilters.of(filter, t, jobTitle, change),
              clearAllLabel: t.hr.common.clearAll,
              removeTooltip: t.hr.common.removeFilter,
              onClearAll: clearAll,
            ),
            list: PagedListView<ApplicantEntity>(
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
              emptyIcon: Icons.person_search_outlined,
              retryLabel: t.hr.common.retry,
              loadingLabel: t.hr.common.loading,
              onRefresh: bloc.refreshAndWait,
              onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
              onRetry: () => bloc.add(const PagedListRefreshRequested()),
              summaryBuilder: (success) =>
                  l.summary(n: success.totalItems ?? success.items.length),
              skeletonItemBuilder: (_) => const ApplicantCardSkeleton(),
              itemBuilder: (context, item, _) {
                final applicant = ApplicantViewMapper.map(item, t);
                return ApplicantCard(
                  applicant: applicant,
                  onTap: () => ApplicantDetailSheet.show(
                    context,
                    applicant: applicant,
                    footer: BlocProvider.value(
                      value: context.read<CvDownloadCubit>(),
                      child: ApplicantCvAction(
                        applicantId: item.id,
                        hasCv: applicant.hasCv,
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
