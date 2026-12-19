import 'dart:ui' show Color;

/// One labelled share of a total, already coloured, ready for any chart.
final class ChartBucket {
  const ChartBucket({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;
}
