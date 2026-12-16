import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/constants/app_consts.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';

/// Stepper for the years-of-experience filter: minus, the current value and
/// plus. `null` means "any experience"; stepping down from one year goes back
/// to it, so the filter can be switched off without a separate control.
class EmployeeSkillYearsCounter extends StatelessWidget {
  const EmployeeSkillYearsCounter({
    required this.years,
    required this.onChanged,
    super.key,
  });

  /// The exact years the list is filtered by, or `null` for any.
  final int? years;
  final ValueChanged<int?> onChanged;

  static const double _valueMinWidth = 64;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.employeeSkills;
    final colors = context.colors;
    final value = years;

    return Semantics(
      container: true,
      label: l.filter.years,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: AppRadius.borderFull,
          border: Border.all(color: colors.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppButton.icon(
              icon: const Icon(Icons.remove_rounded),
              semanticLabel: l.filter.yearsDecrease,
              variant: AppButtonVariant.text,
              onPressed: value == null
                  ? null
                  : () {
                      AppHaptics.selection();
                      onChanged(value > 1 ? value - 1 : null);
                    },
            ),
            ConstrainedBox(
              constraints: BoxConstraints(
                minWidth: Responsive.width(_valueMinWidth),
              ),
              child: AppAnimatedSwitcher(
                child: Text(
                  value == null ? l.filter.yearsAny : l.years(n: value),
                  key: ValueKey<int?>(value),
                  style: context.textStyles.labelLarge,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            AppButton.icon(
              icon: const Icon(Icons.add_rounded),
              semanticLabel: l.filter.yearsIncrease,
              variant: AppButtonVariant.text,
              onPressed: (value ?? 0) >= AppConsts.hrMaxYearsExperience
                  ? null
                  : () {
                      AppHaptics.selection();
                      onChanged((value ?? 0) + 1);
                    },
            ),
          ],
        ),
      ),
    );
  }
}
