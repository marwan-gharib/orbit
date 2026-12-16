import 'package:orbit/core/helpers/wire_dates.dart';

/// Defensive readers for decoded JSON (DATA-3): a missing key or a wrong type
/// throws a [FormatException], which the error mapper turns into a parsing
/// failure instead of letting a bad payload crash the UI later.
abstract final class JsonReader {
  /// [value] as a JSON object, or a [FormatException].
  static Map<String, dynamic> object(Object? value) {
    if (value is Map) return Map<String, dynamic>.from(value);
    throw const FormatException('Expected a JSON object.');
  }

  /// The object stored under [key] in a single-item response such as
  /// `{"contract": {...}}`.
  static Map<String, dynamic> wrapped(Object? body, String key) =>
      object(object(body)[key]);

  static int requiredInt(Map<String, dynamic> json, String key) =>
      optionalInt(json, key) ?? (throw FormatException('Missing int "$key".'));

  static int? optionalInt(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is int) return value;
    if (value is num && value == value.truncateToDouble()) return value.toInt();
    throw FormatException('Invalid int "$key".');
  }

  static String requiredString(Map<String, dynamic> json, String key) =>
      optionalString(json, key) ??
      (throw FormatException('Missing string "$key".'));

  static String? optionalString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is String) return value;
    throw FormatException('Invalid string "$key".');
  }

  /// A text field the backend may leave blank or null (notes, old values).
  static String stringOrEmpty(Map<String, dynamic> json, String key) =>
      optionalString(json, key) ?? '';

  /// A number sent as a JSON number or as a numeric string (decimal fields).
  static num requiredNum(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is num) return value;
    if (value is String) {
      final parsed = num.tryParse(value.trim());
      if (parsed != null) return parsed;
    }
    throw FormatException('Missing number "$key".');
  }

  static bool requiredBool(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is bool) return value;
    throw FormatException('Missing bool "$key".');
  }

  /// Like [requiredNum], but a missing or null value stays null.
  static num? optionalNum(Map<String, dynamic> json, String key) =>
      json[key] == null ? null : requiredNum(json, key);

  /// The list stored under [key].
  static List<Object?> requiredList(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is List) return value;
    throw FormatException('Missing list "$key".');
  }

  /// The list of objects under [key], each parsed by [itemFromJson].
  static List<T> objectList<T>(
    Map<String, dynamic> json,
    String key,
    T Function(Map<String, dynamic> json) itemFromJson,
  ) => [for (final item in requiredList(json, key)) itemFromJson(object(item))];

  /// A date-only field, normalized to a UTC calendar day ([WireDates]).
  static DateTime requiredDate(Map<String, dynamic> json, String key) =>
      WireDates.parseDateOnly(requiredString(json, key));

  static DateTime? optionalDate(Map<String, dynamic> json, String key) {
    final raw = optionalString(json, key);
    if (raw == null || raw.trim().isEmpty) return null;
    return WireDates.parseDateOnly(raw);
  }

  /// An ISO-8601 instant, always returned in UTC (zone conversion belongs to
  /// the presentation layer).
  static DateTime requiredInstant(Map<String, dynamic> json, String key) =>
      DateTime.parse(requiredString(json, key)).toUtc();

  static DateTime? optionalInstant(Map<String, dynamic> json, String key) {
    final raw = optionalString(json, key);
    if (raw == null || raw.trim().isEmpty) return null;
    return DateTime.parse(raw).toUtc();
  }
}
