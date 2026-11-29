import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/utils/paged_result.dart';

/// Parses the DRF-style page envelope shared by every paginated endpoint:
/// `{count, next, previous, results: [...]}`.
abstract final class PagedEnvelope {
  /// [page] is the page that was requested; `hasMore` comes from `next` only
  /// (DATA-7) and `count` is kept as the display-only total.
  static PagedResult<T> parse<T>(
    Object? body, {
    required int page,
    required T Function(Map<String, dynamic> json) itemFromJson,
  }) {
    final envelope = JsonReader.object(body);
    final results = envelope[ApiKeys.resultsKey];
    if (results is! List) {
      throw const FormatException('Missing page results.');
    }
    final next = envelope[ApiKeys.nextKey];
    final count = envelope[ApiKeys.countKey];
    final hasMore = next != null;
    return PagedResult<T>(
      items: [for (final raw in results) itemFromJson(JsonReader.object(raw))],
      hasMore: hasMore,
      nextPage: hasMore ? page + 1 : null,
      totalItems: count is int ? count : null,
    );
  }
}
