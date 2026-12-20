import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_filter_button.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';
import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_list/appraisal_list_cubit.dart';
import 'package:orbit/features/hr_appraisals/presentation/mappers/appraisal_active_filters.dart';
import 'package:orbit/features/hr_appraisals/presentation/mappers/appraisal_labels.dart';
import 'package:orbit/features/hr_appraisals/presentation/mappers/appraisal_view_mapper.dart';
import 'package:orbit/features/hr_appraisals/presentation/widgets/appraisal_card.dart';
import 'package:orbit/features/hr_appraisals/presentation/widgets/appraisal_card_skeleton.dart';
import 'package:orbit/features/hr_appraisals/presentation/widgets/appraisal_filter_sheet.dart';

/// Appraisals: filters, removable chips and the
/// paginated list.
class AppraisalListScreen extends StatelessWidget {
  const AppraisalListScreen({this.employeeName, super.key});

  /// Display name for the chip of the employee the route scoped the list to.
  final String? employeeName;

  Future<void> _openFilters(
    BuildContext context,
    AppraisalListCubit cubit,
  ) async {
    final result = await AppBottomSheet.show<AppraisalsFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => AppraisalFilterSheet(filter: cubit.filter),
    );
    if (result != null) cubit.applyFilter(result);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.appraisals;
    final cubit = context.read<AppraisalListCubit>();
    void change(AppraisalsFilter filter) => cubit.applyFilter(filter);

    return BlocBuilder<AppraisalListCubit, PagedListState<AppraisalEntity>>(
      builder: (context, state) {
        final filter = cubit.filter;
        final isFiltered =
            filter.rating != null ||
            filter.status != null ||
            filter.employeeId != null;
        void clearAll() => change(const AppraisalsFilter());

        return ListScreenLayout(
          title: l.title,
          header: Row(
            children: [
              Expanded(
                child: AnimatedChipSelector<AppraisalStatus?>(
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
                    for (final value in AppraisalStatus.values)
                      if (value != AppraisalStatus.unknown)
                        ChipItem(
                          value: value,
                          label: AppraisalLabels.status(value, t),
                        ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              ListFilterButton(
                activeCount: AppraisalActiveFilters.sheetCount(filter),
                tooltip: t.hr.common.filtersButton,
                onPressed: () => _openFilters(context, cubit),
              ),
            ],
          ),
          activeFilters: ActiveFilterChips(
            filters: AppraisalActiveFilters.of(filter, t, employeeName, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<AppraisalEntity>(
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
            emptyIcon: Icons.rate_review_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const AppraisalCardSkeleton(),
            itemBuilder: (context, item, _) => AppraisalCard(
              appraisal: AppraisalViewMapper.map(item, t),
              onTap: () =>
                  context.push(HrRouteLocations.appraisalDetails(item.id)),
            ),
          ),
        );
      },
    );
  }
}
