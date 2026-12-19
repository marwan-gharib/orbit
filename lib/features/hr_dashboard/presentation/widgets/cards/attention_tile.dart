import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';

class AttentionItem {
  const AttentionItem(
    this.icon,
    this.color,
    this.label,
    this.count,
    this.route, {
    this.urgent = false,
  });

  final IconData icon;
  final Color color;
  final String label;
  final int count;

  /// Where the list of these items lives; null when no screen shows them.
  final String? route;

  /// Pulses while the count is not zero.
  final bool urgent;
}

/// One counter of the attention card: icon, count and label. Opens the
/// screen behind it when there is one.
class AttentionTile extends StatelessWidget {
  const AttentionTile({super.key, required this.item, this.wide = false});

  final AttentionItem item;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final active = item.count > 0;
    final color = active ? item.color : colors.textSecondary;
    final route = item.route;

    final icon = Container(
      width: HrDashboardLayout.kpiIconBox,
      height: HrDashboardLayout.kpiIconBox,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: AppRadius.borderMd,
      ),
      child: Icon(item.icon, size: HrDashboardLayout.kpiIconSize, color: color),
    );
    final count = AnimatedCounter(
      value: item.count,
      formatter: (n) => '${n.round()}',
      style: textStyles.titleLarge.copyWith(
        fontWeight: FontWeight.w700,
        color: active ? colors.textPrimary : colors.textSecondary,
      ),
      maxLines: 1,
    );
    final label = Text(
      item.label,
      style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );

    final content = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: HrDashboardLayout.tileMinHeight / (wide ? 1.6 : 1),
      ),
      child: AppCard(
        padding: EdgeInsetsDirectional.all(AppSpacing.sm),
        child: wide
            ? Row(
                children: [
                  icon,
                  SizedBox(width: AppSpacing.md),
                  Expanded(child: label),
                  SizedBox(width: AppSpacing.sm),
                  count,
                  if (route != null)
                    Icon(
                      Icons.chevron_right_rounded,
                      color: colors.textSecondary,
                    ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      icon,
                      const Spacer(),
                      if (route != null)
                        Icon(
                          Icons.chevron_right_rounded,
                          color: colors.textSecondary,
                        ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.sm),
                  count,
                  label,
                ],
              ),
      ),
    );

    final pulsing = PulseWidget(active: active && item.urgent, child: content);
    if (route == null) return pulsing;
    return TapScale(
      haptic: HapticType.light,
      onTap: () => context.push(route),
      child: pulsing,
    );
  }
}
