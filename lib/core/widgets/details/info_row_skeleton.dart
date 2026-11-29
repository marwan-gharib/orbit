import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';

/// Placeholder with the exact layout of `InfoRow` (icon, label line, value
/// line and, for masked rows, the reveal button's height).
class InfoRowSkeleton extends StatelessWidget {
  const InfoRowSkeleton({
    this.hasIcon = true,
    this.hasTrailingAction = false,
    super.key,
  });

  /// Whether the real row has a leading icon.
  final bool hasIcon;

  /// Whether the real row has a trailing icon button (masked rows).
  final bool hasTrailingAction;

  static const double _iconSize = 20;
  static const double _labelWidthFactor = 0.3;
  static const double _valueWidthFactor = 0.6;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          if (hasIcon) ...[
            ShimmerBox.circle(width: Responsive.adapt(_iconSize)),
            SizedBox(width: AppSpacing.sm),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                SkeletonText(
                  style: textStyles.labelMedium,
                  widthFactor: _labelWidthFactor,
                ),
                SkeletonText(
                  style: textStyles.bodyLarge,
                  widthFactor: _valueWidthFactor,
                ),
              ],
            ),
          ),
          if (hasTrailingAction)
            const SizedBox.square(dimension: kMinInteractiveDimension),
        ],
      ),
    );
  }
}
