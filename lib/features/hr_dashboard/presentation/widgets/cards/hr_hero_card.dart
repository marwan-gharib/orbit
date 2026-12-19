import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/animations/state/animated_counter.dart';
import 'package:orbit/core/widgets/dashboard/animated_progress_ring.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/hr_delta_badge.dart';

/// Top card: the headcount (counts up) with its monthly change, next to a
/// ring showing today's attendance.
class HrHeroCard extends StatelessWidget {
  const HrHeroCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final t = context.t.hr.dashboard;
    final headcount = overview.kpis.headcount;
    final attendance = overview.kpis.attendance;
    final delta = headcount.deltaMonth;
    final tone = deltaTone(delta, upIsGood: true);
    final ringWidth = HrDashboardLayout.heroRingSize;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: AppRadius.borderXl,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(HrDashboardLayout.cardPadding),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.hero.headcount,
                    style: textStyles.labelLarge.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.xs),
                  AnimatedCounter(
                    value: headcount.value,
                    formatter: (n) => '${n.round()}',
                    style: textStyles.headlineMedium.copyWith(
                      color: colors.onPrimaryContainer,
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      HrDeltaBadge(
                        text: delta == null
                            ? t.hero.noDelta
                            : t.hero.deltaMonth(value: signedNumber(delta)),
                        tone: tone,
                        delta: delta,
                      ),
                      Text(
                        t.hero.asOf(date: Formatters.crmDate(overview.asOf)),
                        style: textStyles.bodySmall.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.md),
            SizedBox(
              width: ringWidth,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedProgressRing(
                    fraction: percentToFraction(attendance.rate),
                    color: colors.primary,
                    size: ringWidth,
                    strokeWidth: HrDashboardLayout.heroRingStroke,
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(
                    t.hero.attendanceToday,
                    style: textStyles.labelSmall.copyWith(
                      color: colors.onPrimaryContainer,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
