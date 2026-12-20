import 'package:flutter/material.dart';

import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/features/hr_work_schedules/presentation/view_models/work_schedule_view_model.dart';

/// One working day of a schedule: the day, its hours and its break. Texts are
/// clipped, so the row never overflows.
class WorkScheduleLineRow extends StatelessWidget {
  const WorkScheduleLineRow({required this.line, super.key});

  final WorkScheduleLineViewModel line;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              line.day,
              style: textStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              line.time,
              style: textStyles.bodyMedium,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              line.breakLabel,
              style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
              textAlign: TextAlign.end,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
