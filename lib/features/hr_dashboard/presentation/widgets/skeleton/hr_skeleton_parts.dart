import 'package:flutter/material.dart';
import 'package:orbit/core/animations/loading/shimmer_box.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';

/// Heights of a [SkeletonLine], named after the text they stand in for.
enum SkeletonLineSize {
  track(8),
  caption(12),
  body(14),
  title(18),
  metric(22),
  value(24),
  headline(28),
  display(32);

  const SkeletonLineSize(this.logicalHeight);

  final double logicalHeight;
}

/// A shimmer line taking [factor] of the available width, so placeholders
/// shrink with the card instead of overflowing it.
class SkeletonLine extends StatelessWidget {
  const SkeletonLine({
    super.key,
    this.factor = 1,
    this.size = SkeletonLineSize.body,
  });

  final double factor;
  final SkeletonLineSize size;

  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      widthFactor: factor,
      alignment: AlignmentDirectional.centerStart,
      child: ShimmerBox(height: Responsive.adapt(size.logicalHeight)),
    );
  }
}

/// Title + subtitle placeholder of a card header.
class SkeletonHeader extends StatelessWidget {
  const SkeletonHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SkeletonLine(factor: 0.45, size: SkeletonLineSize.title),
        SizedBox(height: AppSpacing.xs),
        const SkeletonLine(factor: 0.7, size: SkeletonLineSize.caption),
      ],
    );
  }
}

/// A row of [count] equal chips, like a view selector.
class SkeletonChips extends StatelessWidget {
  const SkeletonChips({super.key, this.count = 3});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) SizedBox(width: AppSpacing.sm),
          Expanded(child: ShimmerBox(height: Responsive.adapt(36))),
        ],
      ],
    );
  }
}

/// The frame of a card skeleton: header, [chipRows] selector rows and the
/// [child] standing in for the content.
class SkeletonCardFrame extends StatelessWidget {
  const SkeletonCardFrame({
    super.key,
    this.chipRows = 1,
    this.chips = 3,
    required this.child,
  });

  final int chipRows;
  final int chips;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsetsDirectional.all(HrDashboardLayout.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SkeletonHeader(),
          for (var i = 0; i < chipRows; i++) ...[
            SizedBox(height: AppSpacing.md),
            SkeletonChips(count: chips),
          ],
          SizedBox(height: AppSpacing.lg),
          child,
        ],
      ),
    );
  }
}

/// A chart-sized block of bars of varying height.
class SkeletonBars extends StatelessWidget {
  const SkeletonBars({super.key});

  static const List<double> _bars = [0.45, 0.7, 0.35, 0.9, 0.6, 0.5];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HrDashboardLayout.chartHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (final (i, factor) in _bars.indexed) ...[
            if (i > 0) SizedBox(width: AppSpacing.md),
            Expanded(
              child: FractionallySizedBox(
                heightFactor: factor,
                alignment: Alignment.bottomCenter,
                child: const ShimmerBox(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A donut with three legend rows beside or under it.
class SkeletonDonut extends StatelessWidget {
  const SkeletonDonut({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(child: ShimmerBox.circle(width: HrDashboardLayout.donutSize)),
        SizedBox(height: AppSpacing.md),
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) SizedBox(height: AppSpacing.sm),
          const SkeletonLine(),
        ],
      ],
    );
  }
}

/// [count] ranked rows: a badge, a line and a bar.
class SkeletonRanking extends StatelessWidget {
  const SkeletonRanking({super.key, this.count = 4});

  final int count;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < count; i++) ...[
          if (i > 0) SizedBox(height: AppSpacing.md),
          Row(
            children: [
              ShimmerBox.circle(width: HrDashboardLayout.rankBadge),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SkeletonLine(factor: 0.6),
                    SizedBox(height: AppSpacing.xs),
                    const SkeletonLine(size: SkeletonLineSize.track),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }
}

/// Three side-by-side stat boxes (totals of a card).
class SkeletonStats extends StatelessWidget {
  const SkeletonStats({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) SizedBox(width: AppSpacing.sm),
          Expanded(child: ShimmerBox(height: Responsive.adapt(56))),
        ],
      ],
    );
  }
}
