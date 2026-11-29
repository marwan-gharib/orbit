import 'package:equatable/equatable.dart';

import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';

/// State of any paginated list (STATE-5): initial, loading, success, empty or
/// error. Widgets switch over it exhaustively (STATE-3).
sealed class PagedListState<T> extends Equatable {
  const PagedListState();

  @override
  List<Object?> get props => const [];
}

final class PagedListInitial<T> extends PagedListState<T> {
  const PagedListInitial();
}

final class PagedListLoading<T> extends PagedListState<T> {
  const PagedListLoading();
}

/// At least one item. [isLoadingMore] and [loadMoreFailure] describe the next
/// page request without replacing the list that is already shown.
final class PagedListSuccess<T> extends PagedListState<T> {
  const PagedListSuccess({
    required this.items,
    required this.hasMore,
    this.nextPage,
    this.totalItems,
    this.isLoadingMore = false,
    this.loadMoreFailure,
    this.refreshFailure,
  });

  final List<T> items;
  final bool hasMore;
  final int? nextPage;

  /// Total matching rows reported by the backend; display-only.
  final int? totalItems;
  final bool isLoadingMore;
  final Failure? loadMoreFailure;

  /// A pull-to-refresh that failed: the items above are the previous ones,
  /// still shown.
  final Failure? refreshFailure;

  PagedListSuccess<T> copyWith({
    List<T>? items,
    bool? hasMore,
    int? nextPage,
    int? totalItems,
    bool? isLoadingMore,
    Failure? loadMoreFailure,
    bool clearLoadMoreFailure = false,
    Failure? refreshFailure,
    bool clearRefreshFailure = false,
  }) => PagedListSuccess<T>(
    items: items ?? this.items,
    hasMore: hasMore ?? this.hasMore,
    nextPage: nextPage ?? this.nextPage,
    totalItems: totalItems ?? this.totalItems,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    loadMoreFailure: clearLoadMoreFailure
        ? null
        : loadMoreFailure ?? this.loadMoreFailure,
    refreshFailure: clearRefreshFailure
        ? null
        : refreshFailure ?? this.refreshFailure,
  );

  @override
  List<Object?> get props => [
    items,
    hasMore,
    nextPage,
    totalItems,
    isLoadingMore,
    loadMoreFailure,
    refreshFailure,
  ];
}

/// The first page came back with no items.
final class PagedListEmpty<T> extends PagedListState<T> {
  const PagedListEmpty();
}

final class PagedListError<T> extends PagedListState<T> {
  const PagedListError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}

/// State for a finished first-page request.
PagedListState<T> pagedListFromFirstPage<T>(ApiResult<PagedResult<T>> result) =>
    result.fold<PagedListState<T>>(
      PagedListError<T>.new,
      (page) => page.items.isEmpty
          ? PagedListEmpty<T>()
          : PagedListSuccess<T>(
              items: page.items,
              hasMore: page.hasMore,
              nextPage: page.nextPage,
              totalItems: page.totalItems,
            ),
    );

/// State for a finished next-page request: the page is appended on success and
/// the failure is kept beside the existing list on error.
PagedListSuccess<T> pagedListAppend<T>(
  PagedListSuccess<T> current,
  ApiResult<PagedResult<T>> result,
) => result.fold<PagedListSuccess<T>>(
  (failure) => current.copyWith(isLoadingMore: false, loadMoreFailure: failure),
  (page) => current.copyWith(
    items: [...current.items, ...page.items],
    hasMore: page.hasMore,
    nextPage: page.nextPage,
    totalItems: page.totalItems,
    isLoadingMore: false,
    clearLoadMoreFailure: true,
  ),
);

/// State for a finished refresh. A failure keeps the list that is already
/// shown (with the failure beside it); anything else replaces it like a first
/// page.
PagedListState<T> pagedListFromRefresh<T>(
  PagedListState<T> current,
  ApiResult<PagedResult<T>> result,
) {
  if (current is PagedListSuccess<T>) {
    final failure = result.fold<Failure?>((failure) => failure, (_) => null);
    if (failure != null) {
      return current.copyWith(isLoadingMore: false, refreshFailure: failure);
    }
  }
  return pagedListFromFirstPage<T>(result);
}
