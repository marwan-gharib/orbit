import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/debounce_transformer.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';

/// Bloc for a paginated list with search-as-you-type (STATE-1: the debounce
/// is the event transformation that justifies a Bloc over a Cubit). A
/// subclass supplies [fetchPage], which calls its use case (STATE-2), and
/// [withSearch], which puts the search text into its filter.
///
/// A request overtaken by a newer start, filter, search or refresh is dropped,
/// so a slow response never overwrites a newer list (STATE-6).
abstract class PagedListBloc<T, F>
    extends Bloc<PagedListEvent, PagedListState<T>> {
  PagedListBloc({
    required F initialFilter,
    required this._pageSize,
    required Duration searchDebounce,
  }) : _filter = initialFilter,
       super(PagedListInitial<T>()) {
    on<PagedListStarted<F>>(_onStarted, transformer: restartable());
    on<PagedListFilterChanged<F>>(_onFilterChanged, transformer: restartable());
    on<PagedListSearchChanged>(
      _onSearchChanged,
      transformer: debounceRestartable(searchDebounce),
    );
    on<PagedListRefreshRequested>(_onRefresh, transformer: restartable());
    on<PagedListLoadMoreRequested>(_onLoadMore, transformer: droppable());
  }

  F _filter;
  final int _pageSize;
  int _requestSeq = 0;

  /// The filter (search text included) the current list was loaded with.
  F get filter => _filter;

  /// One page for [filter]; implemented by calling the feature's use case.
  Future<ApiResult<PagedResult<T>>> fetchPage({
    required F filter,
    required int page,
    required int pageSize,
  });

  /// [filter] with [query] as its search text.
  F withSearch(F filter, String query);

  /// Reloads the first page and completes when it is over, for a
  /// pull-to-refresh indicator.
  Future<void> refreshAndWait() {
    final completer = Completer<void>();
    add(PagedListRefreshRequested(completer: completer));
    return completer.future;
  }

  Future<void> _onStarted(
    PagedListStarted<F> event,
    Emitter<PagedListState<T>> emit,
  ) => _reload(emit, event.filter);

  Future<void> _onFilterChanged(
    PagedListFilterChanged<F> event,
    Emitter<PagedListState<T>> emit,
  ) => _reload(emit, event.filter);

  Future<void> _onSearchChanged(
    PagedListSearchChanged event,
    Emitter<PagedListState<T>> emit,
  ) => _reload(emit, withSearch(_filter, event.query));

  Future<void> _onRefresh(
    PagedListRefreshRequested event,
    Emitter<PagedListState<T>> emit,
  ) async {
    try {
      final seq = ++_requestSeq;
      if (state is! PagedListSuccess<T>) emit(PagedListLoading<T>());
      final result = await fetchPage(
        filter: _filter,
        page: AppConsts.firstPage,
        pageSize: _pageSize,
      );
      if (emit.isDone || seq != _requestSeq) return;
      emit(pagedListFromRefresh<T>(state, result));
    } finally {
      final completer = event.completer;
      if (completer != null && !completer.isCompleted) completer.complete();
    }
  }

  Future<void> _onLoadMore(
    PagedListLoadMoreRequested event,
    Emitter<PagedListState<T>> emit,
  ) async {
    final current = state;
    if (current is! PagedListSuccess<T>) return;
    final page = current.nextPage;
    if (!current.hasMore || current.isLoadingMore || page == null) return;
    final seq = _requestSeq;
    emit(current.copyWith(isLoadingMore: true, clearLoadMoreFailure: true));
    final result = await fetchPage(
      filter: _filter,
      page: page,
      pageSize: _pageSize,
    );
    if (emit.isDone || seq != _requestSeq) return;
    final latest = state;
    if (latest is! PagedListSuccess<T>) return;
    emit(pagedListAppend<T>(latest, result));
  }

  Future<void> _reload(Emitter<PagedListState<T>> emit, F? filter) async {
    if (filter != null) _filter = filter;
    final seq = ++_requestSeq;
    emit(PagedListLoading<T>());
    await _loadFirstPage(emit, seq);
  }

  Future<void> _loadFirstPage(Emitter<PagedListState<T>> emit, int seq) async {
    final result = await fetchPage(
      filter: _filter,
      page: AppConsts.firstPage,
      pageSize: _pageSize,
    );
    if (emit.isDone || seq != _requestSeq) return;
    emit(pagedListFromFirstPage<T>(result));
  }
}
