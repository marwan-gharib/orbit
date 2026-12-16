import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/details/link_row.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';

/// Placeholder with the exact layout of `LinkRow`.
class LinkRowSkeleton extends StatelessWidget {
  const LinkRowSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _captionWidthFactor = 0.3;
  static const double _chevronSize = 24;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    return Row(
      children: [
        ShimmerBox.circle(width: Responsive.adapt(LinkRow.avatarSize)),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SkeletonText(
                style: textStyles.titleMedium,
                widthFactor: _nameWidthFactor,
              ),
              SkeletonText(
                style: textStyles.bodySmall,
                widthFactor: _captionWidthFactor,
              ),
            ],
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        SizedBox.square(dimension: Responsive.adapt(_chevronSize)),
      ],
    );
  }
}
