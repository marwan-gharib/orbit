import 'package:orbit/core/utils/paged_result.dart';

extension PagedResultMapping<T> on PagedResult<T> {
  /// Same page with every item converted (model → entity), paging state kept.
  PagedResult<R> mapItems<R>(R Function(T item) transform) => PagedResult<R>(
    items: [for (final item in items) transform(item)],
    hasMore: hasMore,
    nextPage: nextPage,
    nextCursor: nextCursor,
    totalItems: totalItems,
  );
}
