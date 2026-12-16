import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_status.dart';
import 'package:orbit/features/hr_attendance/presentation/mappers/attendance_labels.dart';

/// Scrollable row of attendance status chips ("All" first) that filters the
/// list by status.
class AttendanceStatusRow extends StatelessWidget {
  const AttendanceStatusRow({
    required this.status,
    required this.onChanged,
    super.key,
  });

  /// The status the list shows, or `null` for every status.
  final AttendanceStatus? status;
  final ValueChanged<AttendanceStatus?> onChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return AnimatedChipSelector<AttendanceStatus?>(
      scrollable: true,
      selectedValue: status,
      onChanged: onChanged,
      items: [
        ChipItem<AttendanceStatus?>(value: null, label: t.hr.common.all),
        for (final value in AttendanceStatus.values)
          if (value != AttendanceStatus.unknown)
            ChipItem<AttendanceStatus?>(
              value: value,
              label: AttendanceLabels.status(value, t),
            ),
      ],
    );
  }
}
