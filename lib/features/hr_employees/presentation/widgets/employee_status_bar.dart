import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/list_filter_button.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_labels.dart';

/// Header of the employee list: a scrollable row of employment status chips
/// ("All" first) and the button of the filter sheet at its end.
class EmployeeStatusBar extends StatelessWidget {
  const EmployeeStatusBar({
    required this.status,
    required this.onStatusChanged,
    required this.filterCount,
    required this.onOpenFilters,
    super.key,
  });

  /// The status the list shows, or `null` for every status.
  final EmploymentStatus? status;
  final ValueChanged<EmploymentStatus?> onStatusChanged;

  /// How many sheet filters are on (badge on the filter button).
  final int filterCount;
  final VoidCallback onOpenFilters;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: AnimatedChipSelector<EmploymentStatus?>(
            scrollable: true,
            selectedValue: status,
            onChanged: onStatusChanged,
            items: [
              ChipItem<EmploymentStatus?>(
                value: null,
                label: t.hr.common.all,
              ),
              for (final value in EmploymentStatus.values)
                if (value != EmploymentStatus.unknown)
                  ChipItem<EmploymentStatus?>(
                    value: value,
                    label: EmployeeLabels.status(value, t),
                  ),
            ],
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        ListFilterButton(
          activeCount: filterCount,
          tooltip: t.hr.common.filtersButton,
          onPressed: onOpenFilters,
        ),
      ],
    );
  }
}
