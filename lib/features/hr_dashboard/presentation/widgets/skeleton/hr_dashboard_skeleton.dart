import 'package:flutter/material.dart';
import 'package:orbit/core/animations/loading/shimmer_box.dart';
import 'package:orbit/core/animations/loading/shimmer_scope.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/skeleton/hr_skeleton_parts.dart';

/// Skeleton twin of the dashboard: filter bar, hero, 2 × 2 KPIs and one
/// placeholder per card, in the same order and with the same structure.
///
/// Card surfaces stay outside the shimmer; only the placeholder shapes
/// shimmer, so the layout stays readable while loading.
class HrDashboardSkeleton extends StatelessWidget {
  const HrDashboardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: HrDashboardLayout.pageGap);

    return Semantics(
      label: context.t.hr.dashboard.subtitle,
      excludeSemantics: true,
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsetsDirectional.only(
          start: HrDashboardLayout.pageGap,
          end: HrDashboardLayout.pageGap,
          top: AppSpacing.sm,
          bottom: HrDashboardLayout.listBottomPadding,
        ),
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: HrDashboardLayout.maxContentWidth,
            ),
            child: ShimmerScope(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _FilterBarSkeleton(),
                  gap,
                  const _HeroSkeleton(),
                  gap,
                  const _KpiGridSkeleton(),
                  gap,
                  const SkeletonCardFrame(chipRows: 2, child: SkeletonBars()),
                  gap,
                  const SkeletonCardFrame(
                    chipRows: 2,
                    chips: 2,
                    child: SkeletonDonut(),
                  ),
                  gap,
                  const SkeletonCardFrame(chips: 2, child: _TilesSkeleton()),
                  gap,
                  SkeletonCardFrame(
                    chips: 4,
                    child: Column(
                      children: [
                        const SkeletonStats(),
                        SizedBox(height: AppSpacing.lg),
                        const SkeletonBars(),
                      ],
                    ),
                  ),
                  gap,
                  const SkeletonCardFrame(
                    chipRows: 2,
                    chips: 4,
                    child: SkeletonDonut(),
                  ),
                  gap,
                  const SkeletonCardFrame(child: SkeletonRanking(count: 5)),
                  gap,
                  SkeletonCardFrame(
                    child: Column(
                      children: [
                        const SkeletonLine(
                          factor: 0.5,
                          size: SkeletonLineSize.headline,
                        ),
                        SizedBox(height: AppSpacing.lg),
                        const SkeletonBars(),
                      ],
                    ),
                  ),
                  gap,
                  SkeletonCardFrame(
                    chips: 4,
                    child: Column(
                      children: [
                        const SkeletonStats(),
                        SizedBox(height: AppSpacing.lg),
                        const SkeletonRanking(count: 5),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterBarSkeleton extends StatelessWidget {
  const _FilterBarSkeleton();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: SkeletonChips(count: 2)),
        SizedBox(width: AppSpacing.md),
        ShimmerBox(
          width: HrDashboardLayout.filterButtonHeight,
          height: HrDashboardLayout.filterButtonHeight,
        ),
      ],
    );
  }
}

class _HeroSkeleton extends StatelessWidget {
  const _HeroSkeleton();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.primaryContainer,
        borderRadius: AppRadius.borderXl,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.all(HrDashboardLayout.cardPadding),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SkeletonLine(factor: 0.5),
                  SizedBox(height: AppSpacing.sm),
                  const SkeletonLine(
                    factor: 0.7,
                    size: SkeletonLineSize.display,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  const SkeletonLine(
                    factor: 0.85,
                    size: SkeletonLineSize.metric,
                  ),
                ],
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ShimmerBox.circle(width: HrDashboardLayout.heroRingSize),
                SizedBox(height: AppSpacing.xs),
                ShimmerBox(
                  width: HrDashboardLayout.heroRingSize,
                  height: Responsive.adapt(12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KpiGridSkeleton extends StatelessWidget {
  const _KpiGridSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget card() => ConstrainedBox(
      constraints: BoxConstraints(minHeight: HrDashboardLayout.kpiMinHeight),
      child: AppCard(
        padding: EdgeInsetsDirectional.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                ShimmerBox(
                  width: HrDashboardLayout.kpiIconBox,
                  height: HrDashboardLayout.kpiIconBox,
                ),
                SizedBox(width: AppSpacing.sm),
                const Expanded(
                  child: SkeletonLine(size: SkeletonLineSize.caption),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.md),
            const SkeletonLine(factor: 0.6, size: SkeletonLineSize.value),
            SizedBox(height: AppSpacing.xs),
            const SkeletonLine(factor: 0.4, size: SkeletonLineSize.title),
            SizedBox(height: AppSpacing.xs),
            const SkeletonLine(factor: 0.8, size: SkeletonLineSize.caption),
          ],
        ),
      ),
    );

    return Column(
      children: [
        for (var row = 0; row < 2; row++) ...[
          if (row > 0) SizedBox(height: AppSpacing.md),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: card()),
                SizedBox(width: AppSpacing.md),
                Expanded(child: card()),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _TilesSkeleton extends StatelessWidget {
  const _TilesSkeleton();

  @override
  Widget build(BuildContext context) {
    final gap = AppSpacing.sm;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - gap) / 2;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var i = 0; i < 4; i++)
              SizedBox(
                width: width,
                child: ShimmerBox(height: HrDashboardLayout.tileMinHeight),
              ),
          ],
        );
      },
    );
  }
}
