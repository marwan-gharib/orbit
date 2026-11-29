/// Events of [PagedListBloc]; a screen sends them, the bloc turns them into
/// [PagedListState]s.
sealed class PagedListEvent {
  const PagedListEvent();
}

/// First load; an optional [filter] replaces the one the bloc started with.
final class PagedListStarted<F> extends PagedListEvent {
  const PagedListStarted([this.filter]);

  final F? filter;
}

/// The user changed the filters: reload from the first page.
final class PagedListFilterChanged<F> extends PagedListEvent {
  const PagedListFilterChanged(this.filter);

  final F filter;
}

/// The search text changed. Debounced, so only the last text of a burst of
/// keystrokes reaches the backend.
final class PagedListSearchChanged extends PagedListEvent {
  const PagedListSearchChanged(this.query);

  final String query;
}

final class PagedListRefreshRequested extends PagedListEvent {
  const PagedListRefreshRequested();
}

final class PagedListLoadMoreRequested extends PagedListEvent {
  const PagedListLoadMoreRequested();
}
