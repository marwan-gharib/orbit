import 'package:flutter/material.dart';

import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';

/// Placeholder with the exact layout of `SectionCard`: the title line and the
/// given [child] rows (build them from `InfoRowSkeleton`).
class SectionCardSkeleton extends StatelessWidget {
  const SectionCardSkeleton({required this.child, super.key});

  final Widget child;

  static const double _titleWidthFactor = 0.3;

  @override
  Widget build(BuildContext context) => AppCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        SkeletonText(
          style: context.textStyles.titleSmall,
          widthFactor: _titleWidthFactor,
        ),
        SizedBox(height: AppSpacing.sm),
        child,
      ],
    ),
  );
}
