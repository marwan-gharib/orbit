import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';

/// Sizes of the HR dashboard (RESP-2: every value goes through the theme
/// tokens or [Responsive]).
abstract final class HrDashboardLayout {
  static double get pageGap => AppSpacing.md;
  static double get cardPadding => AppSpacing.md;

  /// Keeps the last card clear of the floating navigation bar.
  static double get listBottomPadding => Responsive.adapt(96);
  static double get maxContentWidth => Responsive.width(720);

  static double get heroRingSize => Responsive.adapt(88);
  static double get heroRingStroke => Responsive.adapt(9);
  static double get miniRingSize => Responsive.adapt(64);
  static double get miniRingStroke => Responsive.adapt(7);

  static double get kpiIconBox => Responsive.adapt(36);
  static double get kpiIconSize => Responsive.adapt(20);
  static double get kpiMinHeight => Responsive.adapt(144);
  static double get tileMinHeight => Responsive.adapt(96);

  static double get donutSize => Responsive.adapt(150);
  static double get chartHeight => Responsive.adapt(220);
  static double get barTrackHeight => Responsive.adapt(8);
  static double get funnelBarHeight => Responsive.adapt(14);
  static double get rankBadge => Responsive.adapt(22);
  static double get filterButtonHeight => Responsive.adapt(40);

  /// Columns of the ring grid.
  static const int gridColumns = 3;

  /// Most categories a bar chart shows before the rest become "Others".
  static const int maxBars = 8;

  /// Cards that enter with a stagger before the rest appear together.
  static const int staggerCap = 8;
}
