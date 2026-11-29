import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/core/widgets/lists/synced_search_field.dart';
import 'package:orbit/features/hr_skill_categories/domain/entities/skill_category_entity.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/skill_categories_filter.dart';
import 'package:orbit/features/hr_skill_categories/presentation/cubits/skill_category_list/skill_category_list_cubit.dart';
import 'package:orbit/features/hr_skill_categories/presentation/mappers/skill_category_view_mapper.dart';
import 'package:orbit/features/hr_skill_categories/presentation/widgets/skill_category_card.dart';
import 'package:orbit/features/hr_skill_categories/presentation/widgets/skill_category_card_skeleton.dart';

/// The skill categories: a name search and the paginated list. Tapping a
/// category opens its skills.
class SkillCategoryListScreen extends StatelessWidget {
  const SkillCategoryListScreen({super.key});

  static const double _maxContentWidth = 720;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.skillCategories;
    final cubit = context.read<SkillCategoryListCubit>();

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
                BlocBuilder<
                  SkillCategoryListCubit,
                  PagedListState<SkillCategoryEntity>
                >(
                  builder: (context, state) {
                    final filter = cubit.filter;
                    final isFiltered = filter != const SkillCategoriesFilter();
                    return Column(
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            AppSpacing.md,
                            AppSpacing.sm,
                            AppSpacing.md,
                            AppSpacing.xs,
                          ),
                          child: SyncedSearchField(
                            value: filter.name,
                            hint: l.searchLabel,
                            clearTooltip: t.hr.common.searchClear,
                            onSearch: (text) => cubit.applyFilter(
                              filter.copyWith(
                                name: () => text.isEmpty ? null : text,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: PagedListView<SkillCategoryEntity>(
                            state: state,
                            isFiltered: isFiltered,
                            clearFiltersLabel: t.hr.common.clearFilters,
                            onClearFilters: () => cubit.applyFilter(
                              const SkillCategoriesFilter(),
                            ),
                            emptyTitle: isFiltered
                                ? t.hr.common.filteredEmptyTitle
                                : l.emptyTitle,
                            emptyMessage: isFiltered
                                ? t.hr.common.filteredEmptyMessage
                                : l.emptyMessage,
                            emptyIcon: Icons.category_outlined,
                            retryLabel: t.hr.common.retry,
                            loadingLabel: t.hr.common.loading,
                            onRefresh: cubit.refresh,
                            onLoadMore: cubit.loadMore,
                            onRetry: cubit.refresh,
                            summaryBuilder: (success) => l.summary(
                              n: success.totalItems ?? success.items.length,
                            ),
                            skeletonItemBuilder: (_) =>
                                const SkillCategoryCardSkeleton(),
                            itemBuilder: (context, category, _) =>
                                SkillCategoryCard(
                                  category: SkillCategoryViewMapper.map(
                                    category,
                                  ),
                                  onTap: () => context.push(
                                    HrRouteLocations.skills(
                                      categoryId: category.id,
                                      categoryName: category.name,
                                    ),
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
