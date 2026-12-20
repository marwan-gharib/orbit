import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/empty_state.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/inline_error_banner.dart';
import 'package:orbit/core/widgets/lists/paged_list_footer.dart';
import 'package:orbit/core/widgets/lists/paged_list_row_entrance.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';

/// Renders a [PagedListState] as a complete list screen body:
///
/// - loading → a shimmer list of [skeletonItemBuilder] rows (same shape as the
///   real rows);
/// - error → the error with a retry;
/// - empty → the empty state (with "clear filters" when [isFiltered]);
/// - success → the items with a staggered entrance, pull-to-refresh and a
///   footer that loads the next page. When a later page fails, the items stay
///   and the footer shows the error with a retry.
///
/// The switch between those states is animated. All text comes from the
/// caller (localization lives with the feature).
class PagedListView<T> extends StatelessWidget {
  const PagedListView({
    required this.state,
    required this.itemBuilder,
    required this.skeletonItemBuilder,
    required this.onRefresh,
    required this.onLoadMore,
    required this.onRetry,
    required this.emptyTitle,
    required this.retryLabel,
    required this.loadingLabel,
    this.emptyMessage,
    this.emptyIcon = Icons.inbox_outlined,
    this.isFiltered = false,
    this.clearFiltersLabel,
    this.onClearFilters,
    this.summaryBuilder,
    this.skeletonCount = _defaultSkeletonCount,
    this.bottomPadding,
    super.key,
  }) : assert(
         !isFiltered || (clearFiltersLabel != null && onClearFilters != null),
         'A filtered list needs clearFiltersLabel and onClearFilters.',
       );

  final PagedListState<T> state;

  /// Space under the last item; defaults to the standard page spacing. Set
  /// it larger when a floating button covers the end of the list.
  final double? bottomPadding;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;

  /// One skeleton row shaped like the row [itemBuilder] builds.
  final WidgetBuilder skeletonItemBuilder;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;
  final VoidCallback onRetry;
  final String emptyTitle;
  final String? emptyMessage;
  final IconData emptyIcon;
  final String retryLabel;

  /// Announced to screen readers while the skeleton shows.
  final String loadingLabel;
  final bool isFiltered;
  final String? clearFiltersLabel;
  final VoidCallback? onClearFilters;

  /// Text shown above the first item, such as "69 employees".
  final String Function(PagedListSuccess<T> state)? summaryBuilder;
  final int skeletonCount;

  static const int _defaultSkeletonCount = 8;
  static const double _maxContentWidth = 720;

  @override
  Widget build(BuildContext context) {
    final current = state;
    final (int, Widget) view = switch (current) {
      PagedListInitial<T>() || PagedListLoading<T>() => (0, _loading(context)),
      PagedListError<T>(:final failure) => (1, _error(context, failure)),
      PagedListEmpty<T>() => (2, _empty(context)),
      PagedListSuccess<T>() => (3, _content(context, current)),
    };

    return Align(
      alignment: AlignmentDirectional.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: Responsive.width(_maxContentWidth),
        ),
        child: AppAnimatedSwitcher(
          child: KeyedSubtree(key: ValueKey<int>(view.$1), child: view.$2),
        ),
      ),
    );
  }

  EdgeInsetsGeometry get _listPadding => EdgeInsetsDirectional.fromSTEB(
    AppSpacing.md,
    AppSpacing.sm,
    AppSpacing.md,
    bottomPadding ?? AppSpacing.xl,
  );

  Widget _loading(BuildContext context) => Semantics(
    liveRegion: true,
    label: loadingLabel,
    child: ExcludeSemantics(
      child: ShimmerScope(
        child: ListView.builder(
          primary: false,
          physics: const NeverScrollableScrollPhysics(),
          padding: _listPadding,
          itemCount: skeletonCount,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
            child: skeletonItemBuilder(context),
          ),
        ),
      ),
    ),
  );

  Widget _error(BuildContext context, Failure failure) => ScrollableCenter(
    child: ErrorState(
      message: context.failureText(failure),
      retryAction: (label: retryLabel, onPressed: onRetry),
    ),
  );

  Widget _empty(BuildContext context) => ScrollableCenter(
    child: EmptyState(
      icon: emptyIcon,
      title: emptyTitle,
      message: emptyMessage,
      primaryAction: isFiltered
          ? (label: clearFiltersLabel!, onPressed: onClearFilters!)
          : null,
    ),
  );

  Widget _content(BuildContext context, PagedListSuccess<T> success) {
    final hasBanner = success.refreshFailure != null;
    final hasSummary = summaryBuilder != null;
    final headerCount = (hasBanner ? 1 : 0) + (hasSummary ? 1 : 0);
    final itemCount = headerCount + success.items.length + 1;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        primary: false,
        physics: const AlwaysScrollableScrollPhysics(),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: _listPadding,
        itemCount: itemCount,
        itemBuilder: (context, position) {
          if (hasBanner && position == 0) {
            return Padding(
              padding: EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
              child: InlineErrorBanner(
                message: context.failureText(success.refreshFailure!),
                retryLabel: retryLabel,
                onRetry: onRefresh,
              ),
            );
          }
          if (hasSummary && position == (hasBanner ? 1 : 0)) {
            return _Summary(text: summaryBuilder!(success));
          }
          final index = position - headerCount;
          if (index == success.items.length) {
            return PagedListFooter(
              key: ValueKey<int?>(success.nextPage),
              hasMore: success.hasMore,
              isLoadingMore: success.isLoadingMore,
              failure: success.loadMoreFailure,
              onLoadMore: onLoadMore,
              retryLabel: retryLabel,
              loadingPlaceholder: skeletonItemBuilder(context),
            );
          }
          return PagedListRowEntrance(
            index: index,
            child: Padding(
              padding: EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
              child: itemBuilder(context, success.items[index], index),
            ),
          );
        },
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  const _Summary({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.only(
      bottom: AppSpacing.sm,
      start: AppSpacing.xs,
    ),
    child: Text(
      text,
      style: context.textStyles.labelMedium.copyWith(
        color: context.colors.textSecondary,
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    ),
  );
}
