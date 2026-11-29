import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/lists/filter_choice.dart';
import 'package:orbit/core/widgets/lists/filter_choice_group.dart';
import 'package:orbit/core/widgets/lists/filter_date_field.dart';
import 'package:orbit/core/widgets/lists/filter_sheet_scaffold.dart';
import 'package:orbit/features/hr_employees/domain/entities/employee_enums.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_labels.dart';

/// Filter sheet of the employee list. It edits a draft and returns the new
/// [EmployeesFilter] when the user applies it (`null` if dismissed).
class EmployeeFilterSheet extends StatefulWidget {
  const EmployeeFilterSheet({required this.filter, super.key});

  final EmployeesFilter filter;

  @override
  State<EmployeeFilterSheet> createState() => _EmployeeFilterSheetState();
}

class _EmployeeFilterSheetState extends State<EmployeeFilterSheet> {
  late EmployeeGender? _gender = widget.filter.gender;
  late EmploymentStatus? _status = widget.filter.employmentStatus;
  late EmploymentType? _type = widget.filter.employmentType;
  late DateTime? _hireDate = widget.filter.hireDate;

  void _apply() => context.pop(
    widget.filter.copyWith(
      gender: () => _gender,
      employmentStatus: () => _status,
      employmentType: () => _type,
      hireDate: () => _hireDate,
    ),
  );

  void _reset() => setState(() {
    _gender = null;
    _status = null;
    _type = null;
    _hireDate = null;
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.employees.filter;
    final gap = SizedBox(height: AppSpacing.lg);

    return FilterSheetScaffold(
      title: l.title,
      applyLabel: t.hr.common.applyFilters,
      resetLabel: t.hr.common.resetFilters,
      onApply: _apply,
      onReset: _reset,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          FilterChoiceGroup<EmploymentStatus>(
            label: l.status,
            selected: _status,
            onChanged: (value) => setState(() => _status = value),
            choices: [
              for (final status in EmploymentStatus.values)
                if (status != EmploymentStatus.unknown)
                  FilterChoice(
                    value: status,
                    label: EmployeeLabels.status(status, t),
                  ),
            ],
          ),
          gap,
          FilterChoiceGroup<EmploymentType>(
            label: l.type,
            selected: _type,
            onChanged: (value) => setState(() => _type = value),
            choices: [
              for (final type in EmploymentType.values)
                if (type != EmploymentType.unknown)
                  FilterChoice(
                    value: type,
                    label: EmployeeLabels.type(type, t),
                  ),
            ],
          ),
          gap,
          FilterChoiceGroup<EmployeeGender>(
            label: l.gender,
            selected: _gender,
            onChanged: (value) => setState(() => _gender = value),
            choices: [
              for (final gender in EmployeeGender.values)
                if (gender != EmployeeGender.unknown)
                  FilterChoice(
                    value: gender,
                    label: EmployeeLabels.gender(gender, t),
                  ),
            ],
          ),
          gap,
          FilterDateField(
            label: l.hireDate,
            value: _hireDate,
            format: Formatters.crmDate,
            clearTooltip: t.hr.common.clearDate,
            onChanged: (value) => setState(() => _hireDate = value),
          ),
          gap,
        ],
      ),
    );
  }
}
