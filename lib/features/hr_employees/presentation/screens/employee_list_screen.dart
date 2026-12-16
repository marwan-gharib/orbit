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
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_list/employee_list_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_active_filters.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_view_mapper.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_card.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_card_skeleton.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_filter_sheet.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_status_bar.dart';

/// The employee directory: status chips, the filter sheet and the paginated
/// list.
class EmployeeListScreen extends StatelessWidget {
  const EmployeeListScreen({super.key});

  Future<void> _openFilters(
    BuildContext context,
    EmployeeListCubit cubit,
  ) async {
    final result = await AppBottomSheet.show<EmployeesFilter>(
      context: context,
      isScrollControlled: true,
      builder: (_) => EmployeeFilterSheet(filter: cubit.filter),
    );
    if (result != null) await cubit.applyFilter(result);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.employees;
    final cubit = context.read<EmployeeListCubit>();

    return BlocBuilder<EmployeeListCubit, PagedListState<EmployeeEntity>>(
      builder: (context, state) {
        final filter = cubit.filter;
        final isFiltered = filter != const EmployeesFilter();
        void clearAll() => cubit.applyFilter(const EmployeesFilter());

        return ListScreenLayout(
          title: l.title,
          header: EmployeeStatusBar(
            status: filter.employmentStatus,
            onStatusChanged: (status) => cubit.applyFilter(
              filter.copyWith(employmentStatus: () => status),
            ),
            filterCount: EmployeeActiveFilters.sheetCount(filter),
            onOpenFilters: () => _openFilters(context, cubit),
          ),
          activeFilters: ActiveFilterChips(
            filters: EmployeeActiveFilters.of(filter, t, cubit.applyFilter),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<EmployeeEntity>(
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
            emptyIcon: Icons.groups_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const EmployeeCardSkeleton(),
            itemBuilder: (context, employee, _) => EmployeeCard(
              employee: EmployeeViewMapper.map(employee, t),
              onTap: () =>
                  context.push(HrRouteLocations.employeeDetails(employee.id)),
            ),
          ),
        );
      },
    );
  }
}
