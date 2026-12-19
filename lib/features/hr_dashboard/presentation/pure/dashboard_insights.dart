import 'package:flutter/material.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_bucket_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';

/// Display-only derivations of the overview. Nothing here is business logic:
/// every figure comes from the API, these only reshape it for the charts.

/// [part] as a share (0..1) of [total]; 0 when [total] is not positive.
double shareOf(double part, double total) =>
    total <= 0 ? 0 : (part / total).clamp(0.0, 1.0);

/// A percentage the API sends as `0..100` as a fraction (0..1).
double percentToFraction(num percent) => (percent / 100).clamp(0.0, 1.0);

/// Whether a change is good, bad, neutral or absent.
enum DeltaTone { good, bad, neutral, flat }

/// How to read a change: [upIsGood] is true when growing is good news,
/// false when it is bad, null when it is neither (e.g. payroll cost).
DeltaTone deltaTone(num? delta, {required bool? upIsGood}) {
  if (delta == null || delta == 0) return DeltaTone.flat;
  if (upIsGood == null) return DeltaTone.neutral;
  return (delta > 0) == upIsGood ? DeltaTone.good : DeltaTone.bad;
}

Color toneColor(BuildContext context, DeltaTone tone) {
  final colors = context.colors;
  return switch (tone) {
    DeltaTone.good => colors.success,
    DeltaTone.bad => colors.error,
    DeltaTone.neutral => colors.warning,
    DeltaTone.flat => colors.textSecondary,
  };
}

/// `+3`, `-2.5`, `0`: a signed number with at most one decimal.
String signedNumber(num value) {
  if (value == 0) return '0';
  final text = value.abs() == value.abs().truncate()
      ? '${value.abs().truncate()}'
      : value.abs().toStringAsFixed(1);
  return value > 0 ? '+$text' : '-$text';
}

/// The colour of the [index]-th series or category; the same index always
/// gets the same colour in every chart.
Color seriesColor(BuildContext context, int index) {
  final colors = context.colors;
  final palette = [
    colors.primary,
    colors.secondary,
    colors.success,
    colors.warning,
    colors.error,
    colors.inversePrimary,
    colors.textSecondary,
  ];
  return palette[index % palette.length];
}

/// Axis labels for [months]: `Jan`, or `Jan 26` when they span two years.
List<String> monthLabels(List<DateTime> months) {
  final years = {for (final m in months) m.year};
  return [
    for (final m in months)
      years.length > 1 ? Formatters.monthYear(m) : Formatters.monthShort(m),
  ];
}

/// Buckets with a colour per position, empty ones kept so the legend stays
/// stable.
List<ChartBucket> coloredBuckets(
  BuildContext context,
  List<DashboardBucketEntity> buckets, {
  required String unknownLabel,
}) => [
  for (final (i, b) in buckets.indexed)
    ChartBucket(
      label: b.label.trim().isEmpty ? unknownLabel : b.label,
      value: b.count.toDouble(),
      color: seriesColor(context, i),
    ),
];

/// The [max] biggest buckets, with the rest summed into one [otherLabel]
/// bucket, so a bar chart never has more bars than fit.
List<ChartBucket> topBuckets(
  List<ChartBucket> buckets,
  int max, {
  required String otherLabel,
  required Color otherColor,
}) {
  if (buckets.length <= max) return buckets;
  final sorted = [...buckets]..sort((a, b) => b.value.compareTo(a.value));
  final head = sorted.take(max - 1).toList();
  final rest = sorted.skip(max - 1).fold<double>(0, (s, b) => s + b.value);
  return [
    ...head,
    ChartBucket(label: otherLabel, value: rest, color: otherColor),
  ];
}

double totalOf(List<ChartBucket> buckets) =>
    buckets.fold<double>(0, (sum, b) => sum + b.value);

/// True when the overview has nothing to draw: no employees, no payroll, no
/// hiring and nothing waiting for attention.
bool hasNoDashboardData(DashboardOverviewEntity overview) =>
    overview.kpis.headcount.value == 0 &&
    overview.workforceMix.total == 0 &&
    overview.departments.total == 0 &&
    overview.payrollTrend.current.total == 0 &&
    overview.hiringPipeline.candidates == 0 &&
    overview.hiringPipeline.openJobs == 0 &&
    overview.attention.total == 0;
