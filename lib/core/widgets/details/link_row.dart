import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/details/initials_avatar.dart';

/// A tappable row that points to a related record (the employee a contract
/// belongs to, for example): avatar, name, optional caption and a chevron.
///
/// Keep the layout in step with `LinkRowSkeleton`.
class LinkRow extends StatelessWidget {
  const LinkRow({
    required this.name,
    required this.semanticLabel,
    required this.onTap,
    this.caption,
    super.key,
  });

  final String name;
  final String? caption;

  /// Localized action read by assistive tech, such as "View employee".
  final String semanticLabel;
  final VoidCallback onTap;

  static const double avatarSize = 40;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Semantics(
      button: true,
      label: '$semanticLabel: $name',
      excludeSemantics: true,
      child: TapScale(
        haptic: HapticType.light,
        onTap: onTap,
        child: Row(
          children: [
            InitialsAvatar(name: name, size: avatarSize),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    name,
                    style: textStyles.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    caption ?? semanticLabel,
                    style: textStyles.bodySmall.copyWith(
                      color: colors.textSecondary,
                    ),
                    maxLines: 1,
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
