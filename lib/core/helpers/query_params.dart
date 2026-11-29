import 'package:orbit/core/helpers/wire_dates.dart';

/// Builds the query map of a request.
abstract final class QueryParams {
  /// Keeps only the filters that are set: null values and blank strings never
  /// reach the URL, so an unset filter means "no filter".
  static Map<String, dynamic> compact(Map<String, Object?> raw) =>
      <String, dynamic>{
        for (final entry in raw.entries)
          if (_isActive(entry.value)) entry.key: entry.value,
      };

  /// A date filter as the `yyyy-MM-dd` wire value, or `null` when unset.
  static String? date(DateTime? value) =>
      value == null ? null : WireDates.formatDateOnly(value);

  static bool _isActive(Object? value) =>
      value != null && !(value is String && value.trim().isEmpty);
}
