import 'package:flutter/material.dart';

/// One option of a [FilterChoiceGroup].
@immutable
final class FilterChoice<T> {
  const FilterChoice({required this.value, required this.label, this.icon});

  final T value;

  /// Localized text.
  final String label;
  final IconData? icon;
}
