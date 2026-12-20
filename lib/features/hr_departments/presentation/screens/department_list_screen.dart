import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_departments/domain/entities/department_entity.dart';
import 'package:orbit/features/hr_departments/domain/params/departments_filter.dart';
import 'package:orbit/features/hr_departments/presentation/cubits/department_list/department_list_cubit.dart';
import 'package:orbit/features/hr_departments/presentation/mappers/department_active_filters.dart';
import 'package:orbit/features/hr_departments/presentation/mappers/department_view_mapper.dart';
import 'package:orbit/features/hr_departments/presentation/widgets/department_card.dart';
import 'package:orbit/features/hr_departments/presentation/widgets/department_card_skeleton.dart';
import 'package:orbit/features/hr_departments/presentation/widgets/department_detail_sheet.dart';

/// Departments: filters, removable chips and the
/// paginated list.
class DepartmentListScreen extends StatelessWidget {
  const DepartmentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.departments;
    final cubit = context.read<DepartmentListCubit>();
    void change(DepartmentsFilter filter) => cubit.applyFilter(filter);

    return BlocBuilder<DepartmentListCubit, PagedListState<DepartmentEntity>>(
      builder: (context, state) {
        final filter = cubit.filter;
        final isFiltered = filter.isActive != null;
        void clearAll() => change(const DepartmentsFilter());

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
            filters: DepartmentActiveFilters.of(filter, t, change),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<DepartmentEntity>(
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
            emptyIcon: Icons.apartment_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const DepartmentCardSkeleton(),
            itemBuilder: (context, item, _) {
              final department = DepartmentViewMapper.map(item, t);
              return DepartmentCard(
                department: department,
                onTap: () =>
                    DepartmentDetailSheet.show(context, department: department),
              );
            },
          ),
        );
      },
    );
  }
}
