import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/core/widgets/lists/synced_search_field.dart';
import 'package:orbit/features/hr_skills/domain/entities/skill_entity.dart';
import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';
import 'package:orbit/features/hr_skills/presentation/cubits/skill_list/skill_list_cubit.dart';
import 'package:orbit/features/hr_skills/presentation/mappers/skill_view_mapper.dart';
import 'package:orbit/features/hr_skills/presentation/widgets/skill_card.dart';
import 'package:orbit/features/hr_skills/presentation/widgets/skill_card_skeleton.dart';

/// The skills catalog: a name search, the category filter chip (when the user
/// came from a category) and the paginated list.
class SkillListScreen extends StatelessWidget {
  const SkillListScreen({this.categoryId, this.categoryName, super.key});

  /// Category the list was opened for, shown as a removable chip.
  final int? categoryId;
  final String? categoryName;

  static const double _maxContentWidth = 720;
  static const String _categoryChipId = 'category';

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.skills;
    final cubit = context.read<SkillListCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(l.title)),
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(_maxContentWidth),
            ),
            child: BlocBuilder<SkillListCubit, PagedListState<SkillEntity>>(
              builder: (context, state) {
                final filter = cubit.filter;
                final isFiltered = filter != const SkillsFilter();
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
                    ActiveFilterChips(
                      filters: [
                        if (filter.skillCategoryId != null)
                          ActiveFilter(
                            id: _categoryChipId,
                            label: l.chips.category(
                              name:
                                  categoryName ?? '#${filter.skillCategoryId}',
                            ),
                            onRemoved: () => cubit.applyFilter(
                              filter.copyWith(skillCategoryId: () => null),
                            ),
                          ),
                      ],
                      clearAllLabel: t.hr.common.clearAll,
                      removeTooltip: t.hr.common.removeFilter,
                      onClearAll: () => cubit.applyFilter(const SkillsFilter()),
                    ),
                    Expanded(
                      child: PagedListView<SkillEntity>(
                        state: state,
                        isFiltered: isFiltered,
                        clearFiltersLabel: t.hr.common.clearFilters,
                        onClearFilters: () =>
                            cubit.applyFilter(const SkillsFilter()),
                        emptyTitle: isFiltered
                            ? t.hr.common.filteredEmptyTitle
                            : l.emptyTitle,
                        emptyMessage: isFiltered
                            ? t.hr.common.filteredEmptyMessage
                            : l.emptyMessage,
                        emptyIcon: Icons.psychology_outlined,
                        retryLabel: t.hr.common.retry,
                        loadingLabel: t.hr.common.loading,
                        onRefresh: cubit.refresh,
                        onLoadMore: cubit.loadMore,
                        onRetry: cubit.refresh,
                        summaryBuilder: (success) => l.summary(
                          n: success.totalItems ?? success.items.length,
                        ),
                        skeletonItemBuilder: (_) => const SkillCardSkeleton(),
                        itemBuilder: (context, skill, _) =>
                            SkillCard(skill: SkillViewMapper.map(skill, t)),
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
