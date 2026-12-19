import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/app_text_field.dart';
import 'package:orbit/core/widgets/lists/lists.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';

/// One branch the dashboard can be narrowed to.
typedef DashboardBranchOption = ({int id, String label});

/// Bottom sheet with the dashboard options beyond the period: branch, date,
/// days of the attendance trend and currency. Pops the new
/// [DashboardFilter] on apply.
class HrDashboardFilterSheet extends StatefulWidget {
  const HrDashboardFilterSheet({
    super.key,
    required this.filter,
    required this.branches,
  });

  final DashboardFilter filter;
  final List<DashboardBranchOption> branches;

  @override
  State<HrDashboardFilterSheet> createState() => _HrDashboardFilterSheetState();
}

class _HrDashboardFilterSheetState extends State<HrDashboardFilterSheet> {
  static const List<int> _dayChoices = [3, 6, 14, 30];
  static final RegExp _currencyPattern = RegExp(r'^[A-Za-z]{3}$');

  late int? _branchId = widget.filter.branchId;
  late DateTime? _date = widget.filter.date;
  late int? _days = widget.filter.days;
  late final TextEditingController _currency = TextEditingController(
    text: widget.filter.currency ?? '',
  );
  bool _currencyInvalid = false;

  @override
  void dispose() {
    _currency.dispose();
    super.dispose();
  }

  void _apply() {
    final code = _currency.text.trim();
    if (code.isNotEmpty && !_currencyPattern.hasMatch(code)) {
      setState(() => _currencyInvalid = true);
      return;
    }
    context.pop(
      DashboardFilter(
        rangeMonths: widget.filter.rangeMonths,
        days: _days,
        branchId: _branchId,
        date: _date,
        currency: code.isEmpty ? null : code.toUpperCase(),
      ),
    );
  }

  void _reset() {
    setState(() {
      _branchId = null;
      _date = null;
      _days = null;
      _currency.clear();
      _currencyInvalid = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard.filters;
    final common = context.t.hr.common;
    // A branch that is already applied stays selectable even if the options
    // list was captured before it.
    final branches = widget.branches;

    return FilterSheetScaffold(
      title: t.sheetTitle,
      applyLabel: common.applyFilters,
      resetLabel: common.resetFilters,
      onApply: _apply,
      onReset: _reset,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (branches.isNotEmpty) ...[
            FilterChoiceGroup<int>(
              label: t.branch,
              selected: _branchId,
              onChanged: (v) => setState(() => _branchId = v),
              choices: [
                for (final b in branches)
                  FilterChoice(value: b.id, label: b.label),
              ],
            ),
            SizedBox(height: AppSpacing.lg),
          ],
          FilterDateField(
            label: t.date,
            value: _date,
            format: Formatters.crmDate,
            clearTooltip: common.clearDate,
            onChanged: (v) => setState(() => _date = v),
          ),
          SizedBox(height: AppSpacing.lg),
          FilterChoiceGroup<int>(
            label: t.days,
            selected: _days,
            onChanged: (v) => setState(() => _days = v),
            choices: [
              for (final d in _dayChoices)
                FilterChoice(
                  value: d,
                  label: t.daysOption(n: d),
                ),
            ],
          ),
          SizedBox(height: AppSpacing.lg),
          AppTextField(
            controller: _currency,
            label: t.currency,
            hint: t.currencyHint,
            maxLength: 3,
            textCapitalization: TextCapitalization.characters,
            errorText: _currencyInvalid ? t.currencyInvalid : null,
            onChanged: (_) {
              if (_currencyInvalid) setState(() => _currencyInvalid = false);
            },
          ),
          SizedBox(height: AppSpacing.md),
        ],
      ),
    );
  }
}
