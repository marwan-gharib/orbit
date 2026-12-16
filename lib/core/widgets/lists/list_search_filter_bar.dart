import 'package:flutter/material.dart';

import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/list_filter_button.dart';
import 'package:orbit/core/widgets/lists/synced_search_field.dart';

/// Search field and filter button side by side, the header of most list
/// screens. See [SyncedSearchField] for how [value], [onSearch] and
/// [submitOnly] work.
class ListSearchFilterBar extends StatelessWidget {
  const ListSearchFilterBar({
    required this.searchValue,
    required this.searchHint,
    required this.clearSearchTooltip,
    required this.onSearch,
    required this.filterCount,
    required this.filterTooltip,
    required this.onOpenFilters,
    this.submitOnly = true,
    super.key,
  });

  final String? searchValue;
  final String searchHint;
  final String clearSearchTooltip;
  final ValueChanged<String> onSearch;
  final bool submitOnly;
  final int filterCount;
  final String filterTooltip;
  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Expanded(
        child: SyncedSearchField(
          value: searchValue,
          hint: searchHint,
          clearTooltip: clearSearchTooltip,
          onSearch: onSearch,
          submitOnly: submitOnly,
        ),
      ),
      SizedBox(width: AppSpacing.sm),
      ListFilterButton(
        activeCount: filterCount,
        tooltip: filterTooltip,
        onPressed: onOpenFilters,
      ),
    ],
  );
}
