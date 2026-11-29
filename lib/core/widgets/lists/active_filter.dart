import 'package:flutter/foundation.dart';

/// One removable filter shown as a chip under the search field.
@immutable
final class ActiveFilter {
  const ActiveFilter({
    required this.id,
    required this.label,
    required this.onRemoved,
  });

  /// Stable identity so a chip that stays does not replay its entrance.
  final String id;

  /// Localized text such as "Status: Active".
  final String label;
  final VoidCallback onRemoved;
}
