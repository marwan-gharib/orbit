import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_entity.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_list/employee_list_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_active_filters.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_view_mapper.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_card.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_card_skeleton.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_filter_sheet.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_search_bar.dart';

/// The employee directory: search, filters and the paginated list.
class EmployeeListScreen extends StatelessWidget {
  const EmployeeListScreen({super.key});

  static const double _maxContentWidth = 720;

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

    return Scaffold(
      appBar: AppBar(title: Text(l.title)),
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(_maxContentWidth),
            ),
            child:
                BlocBuilder<EmployeeListCubit, PagedListState<EmployeeEntity>>(
                  builder: (context, state) {
                    final filter = cubit.filter;
                    return Column(
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            AppSpacing.md,
                            AppSpacing.sm,
                            AppSpacing.md,
                            AppSpacing.xs,
                          ),
                          child: EmployeeSearchBar(
                            filter: filter,
                            filterCount: EmployeeActiveFilters.sheetCount(
                              filter,
                            ),
                            onFilterChanged: cubit.applyFilter,
                            onOpenFilters: () => _openFilters(context, cubit),
                          ),
                        ),
                        ActiveFilterChips(
                          filters: EmployeeActiveFilters.of(
                            filter,
                            t,
                            cubit.applyFilter,
                          ),
                          clearAllLabel: t.hr.common.clearAll,
                          removeTooltip: t.hr.common.removeFilter,
                          onClearAll: () =>
                              cubit.applyFilter(const EmployeesFilter()),
                        ),
                        Expanded(
                          child: PagedListView<EmployeeEntity>(
                            state: state,
                            isFiltered: filter != const EmployeesFilter(),
                            clearFiltersLabel: t.hr.common.clearFilters,
                            onClearFilters: () =>
                                cubit.applyFilter(const EmployeesFilter()),
                            emptyTitle: filter == const EmployeesFilter()
                                ? l.emptyTitle
                                : t.hr.common.filteredEmptyTitle,
                            emptyMessage: filter == const EmployeesFilter()
                                ? l.emptyMessage
                                : t.hr.common.filteredEmptyMessage,
                            emptyIcon: Icons.groups_outlined,
                            retryLabel: t.hr.common.retry,
                            loadingLabel: t.hr.common.loading,
                            onRefresh: cubit.refresh,
                            onLoadMore: cubit.loadMore,
                            onRetry: cubit.refresh,
                            summaryBuilder: (success) => l.summary(
                              n: success.totalItems ?? success.items.length,
                            ),
                            skeletonItemBuilder: (_) =>
                                const EmployeeCardSkeleton(),
                            itemBuilder: (context, employee, _) => EmployeeCard(
                              employee: EmployeeViewMapper.map(employee, t),
                              onTap: () => context.push(
                                HrRouteLocations.employeeDetails(employee.id),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
          ),
        ),
      ),
    );
  }
}
