import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/initials_avatar.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_attendance/presentation/view_models/attendance_view_model.dart';

/// One attendance record: employee, date, status badge and the four time
/// figures. A record with a note shows a note icon; tapping the card
/// reveals the note below. The collapsed card has one fixed height.
///
/// Keep the layout in step with `AttendanceCardSkeleton`.
class AttendanceCard extends StatefulWidget {
  const AttendanceCard({required this.record, super.key});

  final AttendanceViewModel record;

  static const double avatarSize = 40;
  static const double noteIconSize = 20;

  @override
  State<AttendanceCard> createState() => _AttendanceCardState();
}

class _AttendanceCardState extends State<AttendanceCard> {
  bool _showNote = false;

  @override
  Widget build(BuildContext context) {
    final record = widget.record;
    final note = record.notes;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final l = context.t.hr.attendance.card;

    return TapScale(
      haptic: HapticType.light,
      onTap: note == null ? null : () => setState(() => _showNote = !_showNote),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                InitialsAvatar(
                  name: record.employeeName,
                  size: AttendanceCard.avatarSize,
                ),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        record.employeeName,
                        style: textStyles.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        record.dateLabel,
                        style: textStyles.bodySmall.copyWith(
                          color: colors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                if (note != null) ...[
                  Icon(
                    Icons.sticky_note_2_outlined,
                    size: Responsive.adapt(AttendanceCard.noteIconSize),
                    color: colors.textSecondary,
                  ),
                  SizedBox(width: AppSpacing.xs),
                ],
                StatusBadge(
                  label: record.statusLabel,
                  status: record.statusTone,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: _Metric(label: l.checkIn, value: record.checkIn),
                ),
                Expanded(
                  child: _Metric(label: l.checkOut, value: record.checkOut),
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Expanded(
                  child: _Metric(label: l.worked, value: record.worked),
                ),
                Expanded(
                  child: _Metric(label: l.overtime, value: record.overtime),
                ),
              ],
            ),
            AnimatedVisibility(
              visible: _showNote && note != null,
              child: Padding(
                padding: EdgeInsetsDirectional.only(top: AppSpacing.sm),
                child: Text(
                  note ?? '',
                  style: textStyles.bodyMedium,
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: textStyles.labelSmall.copyWith(color: colors.textSecondary),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          value,
          style: textStyles.bodyMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
