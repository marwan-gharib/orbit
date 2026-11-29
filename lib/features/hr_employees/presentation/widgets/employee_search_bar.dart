import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/list_filter_button.dart';
import 'package:orbit/core/widgets/lists/list_search_field.dart';
import 'package:orbit/features/hr_employees/domain/params/employees_filter.dart';
import 'package:orbit/features/hr_employees/presentation/models/employee_search_field.dart';

/// Search box + filter button of the employee list.
///
/// The search looks for an exact value in the field picked from the menu on
/// the left, and runs when the user submits (searching on every key press
/// would only return empty pages for half-typed values). Removing the search
/// chip or clearing the box clears the search.
class EmployeeSearchBar extends StatefulWidget {
  const EmployeeSearchBar({
    required this.filter,
    required this.filterCount,
    required this.onFilterChanged,
    required this.onOpenFilters,
    super.key,
  });

  /// The filter the list is showing.
  final EmployeesFilter filter;

  /// How many sheet filters are on (badge on the filter button).
  final int filterCount;
  final ValueChanged<EmployeesFilter> onFilterChanged;
  final VoidCallback onOpenFilters;

  @override
  State<EmployeeSearchBar> createState() => _EmployeeSearchBarState();
}

class _EmployeeSearchBarState extends State<EmployeeSearchBar> {
  late final TextEditingController _controller;
  late EmployeeSearchField _field;

  @override
  void initState() {
    super.initState();
    _field =
        EmployeeSearchField.activeIn(widget.filter) ??
        EmployeeSearchField.firstName;
    _controller = TextEditingController(text: _field.valueIn(widget.filter));
  }

  @override
  void didUpdateWidget(covariant EmployeeSearchBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    final before = EmployeeSearchField.activeIn(oldWidget.filter);
    final after = EmployeeSearchField.activeIn(widget.filter);
    final beforeValue = before?.valueIn(oldWidget.filter);
    final afterValue = after?.valueIn(widget.filter);
    // The search changed from outside (a chip was removed, filters cleared):
    // mirror it in the box.
    if (before != after || beforeValue != afterValue) {
      if (after != null) _field = after;
      _controller.text = afterValue ?? '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(String text) =>
      widget.onFilterChanged(_field.applyTo(widget.filter, text));

  void _pickField(EmployeeSearchField field) {
    setState(() => _field = field);
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onFilterChanged(field.applyTo(widget.filter, text));
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: ListSearchField(
            controller: _controller,
            hint: t.hr.employees.searchLabel(field: _field.label(t)),
            clearTooltip: t.hr.common.searchClear,
            onSubmitted: _submit,
            onCleared: () => _submit(''),
            leading: AppPopupMenu<EmployeeSearchField>(
              tooltip: t.hr.employees.searchBy,
              onSelected: _pickField,
              items: [
                for (final field in EmployeeSearchField.values)
                  CheckedPopupMenuItem<EmployeeSearchField>(
                    value: field,
                    checked: field == _field,
                    child: Text(field.label(t)),
                  ),
              ],
              child: const Icon(Icons.manage_search_rounded),
            ),
          ),
        ),
        SizedBox(width: AppSpacing.sm),
        ListFilterButton(
          activeCount: widget.filterCount,
          tooltip: t.hr.common.filtersButton,
          onPressed: widget.onOpenFilters,
        ),
      ],
    );
  }
}
