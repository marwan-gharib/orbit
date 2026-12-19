import 'package:flutter/material.dart';
import 'package:orbit/core/animations/selection/selection.dart';

/// The sliding chip row that switches a card between its views. Scrolls
/// sideways instead of overflowing when the labels are wider than the card.
class ViewSelector<T> extends StatelessWidget {
  const ViewSelector({
    super.key,
    required this.selected,
    required this.items,
    required this.onChanged,
  });

  final T selected;
  final List<ChipItem<T>> items;
  final ValueChanged<T> onChanged;

  @override
  Widget build(BuildContext context) {
    return AnimatedChipSelector<T>(
      selectedValue: selected,
      onChanged: onChanged,
      scrollable: true,
      items: items,
    );
  }
}
