import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';

/// Cubit for a paginated list with filters but no search-as-you-type
/// (STATE-1). It owns the accumulated items and the paging state; a subclass
/// only supplies [fetchPage], which calls its use case (STATE-2).
///
/// A request that is overtaken by a newer [load], [applyFilter] or [refresh]
/// is dropped, so a slow response can never overwrite a newer list (STATE-6).
abstract class PagedListCubit<T, F> extends Cubit<PagedListState<T>> {
  PagedListCubit({required F initialFilter, required this._pageSize})
    : _filter = initialFilter,
      super(PagedListInitial<T>());

  F _filter;
  final int _pageSize;
  int _requestSeq = 0;

  /// The filter the current list was loaded with.
  F get filter => _filter;

  /// One page for [filter]; implemented by calling the feature's use case.
  Future<ApiResult<PagedResult<T>>> fetchPage({
    required F filter,
    required int page,
    required int pageSize,
  });

  /// Loads the first page, optionally switching to a new [filter].
  Future<void> load([F? filter]) async {
    if (filter != null) _filter = filter;
    final seq = ++_requestSeq;
    emit(PagedListLoading<T>());
    await _loadFirstPage(seq);
  }

  /// Replaces the filter and reloads from the first page.
  Future<void> applyFilter(F filter) => load(filter);

  /// Reloads the first page; a list that is already shown stays on screen
  /// until the new page arrives, and stays (with `refreshFailure` set) if the
  /// reload fails.
  Future<void> refresh() async {
    final seq = ++_requestSeq;
    if (state is! PagedListSuccess<T>) emit(PagedListLoading<T>());
    final result = await fetchPage(
      filter: _filter,
      page: AppConsts.firstPage,
      pageSize: _pageSize,
    );
    if (isClosed || seq != _requestSeq) return;
    emit(pagedListFromRefresh<T>(state, result));
  }

  /// Appends the next page when there is one and none is loading.
  Future<void> loadMore() async {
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
    if (isClosed || seq != _requestSeq) return;
    final latest = state;
    if (latest is! PagedListSuccess<T>) return;
    emit(pagedListAppend<T>(latest, result));
  }

  Future<void> _loadFirstPage(int seq) async {
    final result = await fetchPage(
      filter: _filter,
      page: AppConsts.firstPage,
      pageSize: _pageSize,
    );
    if (isClosed || seq != _requestSeq) return;
    emit(pagedListFromFirstPage<T>(result));
  }
}
