import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employee_documents/presentation/widgets/document_card.dart';

/// Placeholder with the exact layout of `DocumentCard` (progress bar
/// collapsed).
class DocumentCardSkeleton extends StatelessWidget {
  const DocumentCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.55;
  static const double _subtitleWidthFactor = 0.45;
  static const double _badgeWidth = 96;
  static const double _badgeIconSize = 14;
  static const double _dateWidth = 110;
  static const double _buttonGlyphSize = 24;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(DocumentCard.iconTileSize);
    final badgeHeight =
        math.max(
          Responsive.adapt(_badgeIconSize),
          SkeletonText.lineHeight(context, textStyles.labelSmall),
        ) +
        AppSpacing.xxs * 2;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: AppRadius.borderLg,
                child: ShimmerBox(width: tile, height: tile),
              ),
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
                      widthFactor: _subtitleWidthFactor,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.xs),
              SizedBox.square(
                dimension: kMinInteractiveDimension,
                child: Center(
                  child: ShimmerBox.circle(
                    width: Responsive.adapt(_buttonGlyphSize),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              SkeletonPill(width: _badgeWidth, height: badgeHeight),
              const Spacer(),
              SkeletonText(
                style: textStyles.labelSmall,
                fixedWidth: Responsive.width(_dateWidth),
              ),
              SizedBox(width: AppSpacing.xs),
              SizedBox.square(
                dimension: Responsive.adapt(DocumentCard.chevronSize),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
