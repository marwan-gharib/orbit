import 'package:flutter/material.dart';

import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/filter_date_field.dart';

/// Two date fields (from / to) stacked, for a date-range filter. They stack
/// instead of sitting side by side so labels and the clear buttons fit any
/// width and font scale.
class FilterDateRangeFields extends StatelessWidget {
  const FilterDateRangeFields({
    required this.fromLabel,
    required this.toLabel,
    required this.from,
    required this.to,
    required this.format,
    required this.clearTooltip,
    required this.onFromChanged,
    required this.onToChanged,
    super.key,
  });

  final String fromLabel;
  final String toLabel;
  final DateTime? from;
  final DateTime? to;
  final String Function(DateTime day) format;
  final String clearTooltip;
  final ValueChanged<DateTime?> onFromChanged;
  final ValueChanged<DateTime?> onToChanged;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      FilterDateField(
        label: fromLabel,
        value: from,
        format: format,
        clearTooltip: clearTooltip,
        onChanged: onFromChanged,
      ),
      SizedBox(height: AppSpacing.sm),
      FilterDateField(
        label: toLabel,
        value: to,
        format: format,
        clearTooltip: clearTooltip,
        onChanged: onToChanged,
      ),
    ],
  );
}
