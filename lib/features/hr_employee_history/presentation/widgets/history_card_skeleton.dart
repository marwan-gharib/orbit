import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_card.dart';

/// Placeholder with the exact layout of `HistoryCard`.
class HistoryCardSkeleton extends StatelessWidget {
  const HistoryCardSkeleton({super.key});

  static const double _nameWidthFactor = 0.5;
  static const double _typeWidthFactor = 0.35;
  static const double _dateWidth = 72;
  static const double _changeWidthFactor = 0.8;
  static const double _changeTailWidthFactor = 0.5;
  static const double _recorderWidthFactor = 0.45;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(HistoryCard.iconTileSize);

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
                      widthFactor: _typeWidthFactor,
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              SkeletonText(
                style: textStyles.labelSmall,
                fixedWidth: Responsive.width(_dateWidth),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          SkeletonText(
            style: textStyles.bodyMedium,
            widthFactor: _changeWidthFactor,
          ),
          SkeletonText(
            style: textStyles.bodyMedium,
            widthFactor: _changeTailWidthFactor,
          ),
          SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Expanded(
                child: SkeletonText(
                  style: textStyles.labelSmall,
                  widthFactor: _recorderWidthFactor,
                ),
              ),
              SizedBox(width: AppSpacing.xs),
              SizedBox.square(
                dimension: Responsive.adapt(HistoryCard.chevronSize),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
