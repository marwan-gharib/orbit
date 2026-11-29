import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';

/// Icon button that opens a filter sheet. While filters are active it turns
/// filled and shows an animated count badge.
class ListFilterButton extends StatelessWidget {
  const ListFilterButton({
    required this.activeCount,
    required this.tooltip,
    required this.onPressed,
    super.key,
  });

  final int activeCount;

  /// Localized label read by assistive tech.
  final String tooltip;
  final VoidCallback onPressed;

  static const double _badgeMinSize = 18;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final isActive = activeCount > 0;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AppButton.icon(
          icon: const Icon(Icons.tune_rounded),
          semanticLabel: tooltip,
          variant: isActive
              ? AppButtonVariant.filled
              : AppButtonVariant.outlined,
          onPressed: onPressed,
        ),
        PositionedDirectional(
          top: -AppSpacing.xs,
          end: -AppSpacing.xs,
          child: IgnorePointer(
            child: AnimatedVisibility(
              visible: isActive,
              collapseSize: false,
              scaleBegin: 0.6,
              child: Container(
                constraints: BoxConstraints(
                  minWidth: Responsive.adapt(_badgeMinSize),
                  minHeight: Responsive.adapt(_badgeMinSize),
                ),
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.xs,
                ),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.error,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.background,
                    width: Responsive.adapt(2),
                  ),
                ),
                child: AnimatedCounter(
                  value: activeCount,
                  animateFromZero: false,
                  style: textStyles.labelSmall.copyWith(color: colors.onError),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
