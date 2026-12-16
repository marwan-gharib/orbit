import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/wire_dates.dart';

/// Readers for the shapes only the dashboard payload uses.
abstract final class DashboardReader {
  /// A `yyyy-MM` month as the first day of that month.
  static DateTime month(Object? value) {
    if (value is! String) throw const FormatException('Missing month.');
    return WireDates.parseDateOnly('$value-01');
  }

  static List<DateTime> months(Map<String, dynamic> json, String key) => [
    for (final value in JsonReader.requiredList(json, key)) month(value),
  ];

  /// Numbers sent either as JSON numbers or as decimal strings.
  static List<num> numbers(Map<String, dynamic> json, String key) => [
    for (final value in JsonReader.requiredList(json, key))
      JsonReader.requiredNum({key: value}, key),
  ];

  static List<String> strings(Map<String, dynamic> json, String key) => [
    for (final value in JsonReader.requiredList(json, key))
      JsonReader.requiredString({key: value}, key),
  ];

  static Map<String, int> counts(Map<String, dynamic> json, String key) {
    final object = JsonReader.object(json[key]);
    return {
      for (final name in object.keys)
        name: JsonReader.requiredInt(object, name),
    };
  }

  /// A bucket key, which the backend sends as text, an id or null.
  static String? key(Map<String, dynamic> json, String name) =>
      json[name]?.toString();
}
