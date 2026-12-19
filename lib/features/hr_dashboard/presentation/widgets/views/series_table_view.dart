import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/charts/charts.dart';

/// The same series as a plain table: one row per label, one column per
/// series. Columns share the width, so it fits any screen.
class SeriesTableView extends StatelessWidget {
  const SeriesTableView({
    super.key,
    required this.labels,
    required this.series,
    required this.values,
    required this.format,
  });

  final List<String> labels;
  final List<ChartSeries> series;
  final List<List<double>> values;
  final String Function(double value) format;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    Widget cell(
      String text, {
      TextStyle? style,
      TextAlign align = TextAlign.end,
    }) => Expanded(
      child: Text(
        text,
        style: style ?? textStyles.bodyMedium,
        textAlign: align,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    return Column(
      children: [
        if (series.length > 1 || series.first.name.isNotEmpty)
          Padding(
            padding: EdgeInsetsDirectional.only(bottom: AppSpacing.xs),
            child: Row(
              children: [
                cell('', align: TextAlign.start),
                for (final s in series)
                  cell(
                    s.name,
                    style: textStyles.labelMedium.copyWith(color: s.color),
                  ),
              ],
            ),
          ),
        for (final (i, label) in labels.indexed)
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: colors.border)),
            ),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(vertical: AppSpacing.sm),
              child: Row(
                children: [
                  cell(
                    label,
                    style: textStyles.bodyMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                    align: TextAlign.start,
                  ),
                  for (final line in values)
                    cell(
                      format(line[i]),
                      style: textStyles.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
