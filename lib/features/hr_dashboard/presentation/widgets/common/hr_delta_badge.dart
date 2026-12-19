import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';

/// A small pill with an arrow and a change ("+3", "-1.2 pts"), tinted by
/// whether the change is good news.
class HrDeltaBadge extends StatelessWidget {
  const HrDeltaBadge({
    super.key,
    required this.text,
    required this.tone,
    required this.delta,
  });

  final String text;
  final DeltaTone tone;

  /// Sign of the change, which picks the arrow.
  final num? delta;

  @override
  Widget build(BuildContext context) {
    final color = toneColor(context, tone);
    final icon = switch (delta) {
      null => Icons.remove_rounded,
      > 0 => Icons.arrow_upward_rounded,
      < 0 => Icons.arrow_downward_rounded,
      _ => Icons.remove_rounded,
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: AppRadius.borderFull,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: context.textStyles.labelSmall.fontSize,
              color: color,
            ),
            SizedBox(width: AppSpacing.xxs),
            Flexible(
              child: Text(
                text,
                style: context.textStyles.labelSmall.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
