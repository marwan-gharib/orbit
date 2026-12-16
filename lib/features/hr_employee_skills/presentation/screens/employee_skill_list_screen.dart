import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_employee_skills/domain/entities/employee_skill_entity.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/employee_skills_filter.dart';
import 'package:orbit/features/hr_employee_skills/presentation/cubits/employee_skill_list/employee_skill_list_cubit.dart';
import 'package:orbit/features/hr_employee_skills/presentation/mappers/employee_skill_active_filters.dart';
import 'package:orbit/features/hr_employee_skills/presentation/mappers/employee_skill_view_mapper.dart';
import 'package:orbit/features/hr_employee_skills/presentation/widgets/employee_skill_card.dart';
import 'package:orbit/features/hr_employee_skills/presentation/widgets/employee_skill_card_skeleton.dart';
import 'package:orbit/features/hr_employee_skills/presentation/widgets/employee_skill_filter_bar.dart';

/// The skills of employees: a level chip row with a years-of-experience
/// counter, chips for the employee or skill the list was opened for, and the
/// paginated list.
class EmployeeSkillListScreen extends StatelessWidget {
  const EmployeeSkillListScreen({this.employeeName, this.skillName, super.key});

  /// Display names for the chips of the employee / skill the route scoped the
  /// list to (the ids live in the cubit's filter).
  final String? employeeName;
  final String? skillName;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.employeeSkills;
    final cubit = context.read<EmployeeSkillListCubit>();

    return BlocBuilder<
      EmployeeSkillListCubit,
      PagedListState<EmployeeSkillEntity>
    >(
      builder: (context, state) {
        final filter = cubit.filter;
        final isFiltered = filter != const EmployeeSkillsFilter();
        void clearAll() => cubit.applyFilter(const EmployeeSkillsFilter());

        return ListScreenLayout(
          title: l.title,
          header: EmployeeSkillFilterBar(
            level: filter.level,
            years: filter.yearsExperience,
            onLevelChanged: (level) =>
                cubit.applyFilter(filter.copyWith(level: () => level)),
            onYearsChanged: (years) => cubit.applyFilter(
              filter.copyWith(yearsExperience: () => years),
            ),
          ),
          activeFilters: ActiveFilterChips(
            filters: EmployeeSkillActiveFilters.of(
              filter,
              t,
              employeeName: employeeName,
              skillName: skillName,
              onChanged: cubit.applyFilter,
            ),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<EmployeeSkillEntity>(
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
            emptyIcon: Icons.psychology_alt_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const EmployeeSkillCardSkeleton(),
            itemBuilder: (context, skill, _) =>
                EmployeeSkillCard(skill: EmployeeSkillViewMapper.map(skill, t)),
          ),
        );
      },
    );
  }
}
