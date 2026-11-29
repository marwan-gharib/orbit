import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/lists/active_filter.dart';

/// Horizontally scrolling row of the filters that are on, each removable, with
/// a "clear all" action. It collapses away when no filter is active.
class ActiveFilterChips extends StatefulWidget {
  const ActiveFilterChips({
    required this.filters,
    required this.clearAllLabel,
    required this.removeTooltip,
    required this.onClearAll,
    super.key,
  });

  final List<ActiveFilter> filters;
  final String clearAllLabel;

  /// Tooltip of each chip's remove icon.
  final String removeTooltip;
  final VoidCallback onClearAll;

  @override
  State<ActiveFilterChips> createState() => _ActiveFilterChipsState();
}

class _ActiveFilterChipsState extends State<ActiveFilterChips> {
  /// Last non-empty list, kept so the chips stay readable while the row
  /// collapses after the final filter is removed.
  List<ActiveFilter> _shown = const <ActiveFilter>[];

  @override
  Widget build(BuildContext context) {
    if (widget.filters.isNotEmpty) _shown = widget.filters;

    return AnimatedVisibility(
      visible: widget.filters.isNotEmpty,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.xs,
        ),
        child: Row(
          children: [
            for (final filter in _shown)
              Padding(
                key: ValueKey<String>(filter.id),
                padding: EdgeInsetsDirectional.only(end: AppSpacing.sm),
                child: FadeSlideIn(
                  child: _FilterChip(
                    label: filter.label,
                    removeTooltip: widget.removeTooltip,
                    onRemoved: filter.onRemoved,
                  ),
                ),
              ),
            if (_shown.length > 1)
              AppButton.text(
                label: widget.clearAllLabel,
                onPressed: widget.onClearAll,
              ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.removeTooltip,
    required this.onRemoved,
  });

  static const double _maxLabelWidth = 200;

  final String label;
  final String removeTooltip;
  final VoidCallback onRemoved;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return InputChip(
      label: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: Responsive.width(_maxLabelWidth)),
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      labelStyle: textStyles.labelMedium.copyWith(
        color: colors.onPrimaryContainer,
      ),
      backgroundColor: colors.primaryContainer,
      deleteIconColor: colors.onPrimaryContainer,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      deleteButtonTooltipMessage: removeTooltip,
      onDeleted: () {
        AppHaptics.selection();
        onRemoved();
      },
    );
  }
}
