import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';

/// One tappable section of the HR hub: tinted icon, title, short description
/// and a chevron. Text wraps (title up to two lines, description up to three)
/// so it never overflows.
class HrSectionCard extends StatelessWidget {
  const HrSectionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
    required this.onAccent,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;

  /// Tint behind the icon, and the icon color on top of it.
  final Color accent;
  final Color onAccent;
  final VoidCallback onTap;

  static const double _iconTileSize = 52;
  static const double _iconSize = 28;
  static const int _titleMaxLines = 2;
  static const int _descriptionMaxLines = 3;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(_iconTileSize);

    return TapScale(
      haptic: HapticType.light,
      onTap: onTap,
      child: AppCard(
        child: Row(
          children: [
            Container(
              width: tile,
              height: tile,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: AppRadius.borderLg,
              ),
              child: Icon(
                icon,
                color: onAccent,
                size: Responsive.adapt(_iconSize),
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: textStyles.titleMedium,
                    maxLines: _titleMaxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.xxs),
                  Text(
                    description,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: _descriptionMaxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.sm),
            Icon(Icons.chevron_right_rounded, color: colors.textSecondary),
          ],
        ),
      ),
    );
  }
}
