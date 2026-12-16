import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/info_row_skeleton.dart';
import 'package:orbit/core/widgets/details/link_row_skeleton.dart';
import 'package:orbit/core/widgets/details/section_card_skeleton.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_details_view.dart';

/// Placeholder with the exact layout of `HistoryDetailsView`.
class HistoryDetailsSkeleton extends StatelessWidget {
  const HistoryDetailsSkeleton({super.key});

  static const double _typeWidth = 160;
  static const double _employeeWidth = 120;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(HistoryDetailsView.headerTileSize);

    final header = AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ClipRRect(
            borderRadius: AppRadius.borderXl,
            child: ShimmerBox(width: tile, height: tile),
          ),
          SizedBox(height: AppSpacing.md),
          SkeletonText(
            style: textStyles.headlineSmall,
            fixedWidth: Responsive.width(_typeWidth),
            alignment: Alignment.center,
          ),
          SkeletonText(
            style: textStyles.bodyMedium,
            fixedWidth: Responsive.width(_employeeWidth),
            alignment: Alignment.center,
          ),
        ],
      ),
    );

    final sections = <Widget>[
      header,
      const SectionCardSkeleton(
        child: Column(
          children: [
            InfoRowSkeleton(),
            InfoRowSkeleton(),
            InfoRowSkeleton(),
            InfoRowSkeleton(),
          ],
        ),
      ),
      const SectionCardSkeleton(
        child: Column(
          children: [InfoRowSkeleton(), InfoRowSkeleton(), InfoRowSkeleton()],
        ),
      ),
      const SectionCardSkeleton(child: LinkRowSkeleton()),
    ];

    return ShimmerScope(
      child: ListView.separated(
        primary: false,
        physics: const NeverScrollableScrollPhysics(),
        padding: AppSpacing.page,
        itemCount: sections.length,
        separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) => sections[index],
      ),
    );
  }
}
