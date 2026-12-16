import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/skill_categories_filter.dart';
import 'package:orbit/features/hr_skill_categories/presentation/blocs/skill_category_list/skill_category_list_bloc.dart';
import 'package:orbit/features/hr_skill_categories/presentation/mappers/skill_category_view_mapper.dart';
import 'package:orbit/features/hr_skill_categories/presentation/widgets/skill_category_card.dart';
import 'package:orbit/features/hr_skill_categories/presentation/widgets/skill_category_card_skeleton.dart';

/// The skill categories: a name search that runs as you type and the
/// paginated list. Tapping a category opens its skills.
class SkillCategoryListScreen extends StatelessWidget {
  const SkillCategoryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.skillCategories;
    final bloc = context.read<SkillCategoryListBloc>();

    return BlocBuilder<
      SkillCategoryListBloc,
      PagedListState<SkillCategoryEntity>
    >(
      builder: (context, state) {
        final filter = bloc.filter;
        final isFiltered = filter != const SkillCategoriesFilter();
        void clearAll() => bloc.add(
          const PagedListFilterChanged<SkillCategoriesFilter>(
            SkillCategoriesFilter(),
          ),
        );

        return ListScreenLayout(
          title: l.title,
          list: PagedListView<SkillCategoryEntity>(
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
            emptyIcon: Icons.category_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: bloc.refreshAndWait,
            onLoadMore: () => bloc.add(const PagedListLoadMoreRequested()),
            onRetry: () => bloc.add(const PagedListRefreshRequested()),
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const SkillCategoryCardSkeleton(),
            itemBuilder: (context, category, _) => SkillCategoryCard(
              category: SkillCategoryViewMapper.map(category),
              onTap: () => context.push(
                HrRouteLocations.skills(
                  categoryId: category.id,
                  categoryName: category.name,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
