import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';

/// Labelled group of single-select chips for a filter sheet. Tapping the
/// selected chip again clears the selection (`onChanged(null)`). Chips wrap to
/// new lines, so any number of options fits at any width or font scale.
class FilterChoiceGroup<T> extends StatelessWidget {
  const FilterChoiceGroup({
    required this.label,
    required this.choices,
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final String label;
  final List<FilterChoice<T>> choices;
  final T? selected;
  final ValueChanged<T?> onChanged;

  static const double _iconSize = 18;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: textStyles.labelLarge.copyWith(color: colors.textSecondary),
        ),
        SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            for (final choice in choices)
              ChoiceChip(
                label: Text(choice.label),
                avatar: choice.icon == null
                    ? null
                    : Icon(choice.icon, size: Responsive.adapt(_iconSize)),
                selected: choice.value == selected,
                showCheckmark: false,
                labelStyle: textStyles.labelLarge.copyWith(
                  color: choice.value == selected
                      ? colors.onPrimaryContainer
                      : colors.textPrimary,
                ),
                selectedColor: colors.primaryContainer,
                backgroundColor: colors.surface,
                side: BorderSide(
                  color: choice.value == selected
                      ? colors.primary
                      : colors.border,
                ),
                shape: const StadiumBorder(),
                onSelected: (isOn) {
                  AppHaptics.selection();
                  onChanged(isOn ? choice.value : null);
                },
              ),
          ],
        ),
      ],
    );
  }
}
