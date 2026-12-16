import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';
import 'package:orbit/features/hr_skills/presentation/blocs/skill_list/skill_list_bloc.dart';
import 'package:orbit/features/hr_skills/presentation/mappers/skill_view_mapper.dart';
import 'package:orbit/features/hr_skills/presentation/widgets/skill_card.dart';
import 'package:orbit/features/hr_skills/presentation/widgets/skill_card_skeleton.dart';

/// The skills catalog: a name search that runs as you type, the category
/// filter chip (when the user came from a category) and the paginated list.
class SkillListScreen extends StatelessWidget {
  const SkillListScreen({this.categoryId, this.categoryName, super.key});

  /// Category the list was opened for, shown as a removable chip.
  final int? categoryId;
  final String? categoryName;

  static const String _categoryChipId = 'category';

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.skills;
    final bloc = context.read<SkillListBloc>();

    void change(SkillsFilter filter) =>
        bloc.add(PagedListFilterChanged<SkillsFilter>(filter));

    return BlocBuilder<SkillListBloc, PagedListState<SkillEntity>>(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered = filter != const SkillsFilter();
        void clearAll() => change(const SkillsFilter());

        return ListScreenLayout(
          title: l.title,
          activeFilters: ActiveFilterChips(
            filters: [
              if (filter.skillCategoryId != null)
                ActiveFilter(
                  id: _categoryChipId,
                  label: l.chips.category(
                    name: categoryName ?? '#${filter.skillCategoryId}',
                  ),
                  onRemoved: () =>
                      change(filter.copyWith(skillCategoryId: () => null)),
                ),
            ],
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: clearAll,
          ),
          list: PagedListView<SkillEntity>(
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
            emptyIcon: Icons.psychology_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const SkillCardSkeleton(),
            itemBuilder: (context, skill, _) => SkillCard(
              skill: SkillViewMapper.map(skill, t),
              onTap: () => context.push(
                HrRouteLocations.employeeSkills(
                  skillId: skill.id,
                  skillName: skill.name,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
