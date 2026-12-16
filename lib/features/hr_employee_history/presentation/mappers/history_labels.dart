import 'package:flutter/material.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/change_type.dart';

/// Localized text, icon and tint of [ChangeType].
abstract final class HistoryLabels {
  static String type(ChangeType type, Translations t) {
    final l = t.hr.history.type;
    return switch (type) {
      ChangeType.promotion => l.promotion,
      ChangeType.transfer => l.transfer,
      ChangeType.salaryChange => l.salaryChange,
      ChangeType.statusChange => l.statusChange,
      ChangeType.positionChange => l.positionChange,
      ChangeType.other => l.other,
      ChangeType.unknown => l.unknown,
    };
  }

  static IconData icon(ChangeType type) => switch (type) {
    ChangeType.promotion => Icons.trending_up_rounded,
    ChangeType.transfer => Icons.swap_horiz_rounded,
    ChangeType.salaryChange => Icons.payments_outlined,
    ChangeType.statusChange => Icons.flag_outlined,
    ChangeType.positionChange => Icons.work_outline_rounded,
    ChangeType.other => Icons.history_rounded,
    ChangeType.unknown => Icons.history_rounded,
  };

  /// Background and foreground of the type icon.
  static (Color, Color) tint(ChangeType type, AppColorsExtension colors) =>
      switch (type) {
        ChangeType.promotion => (
          colors.successContainer,
          colors.onSuccessContainer,
        ),
        ChangeType.salaryChange => (
          colors.warningContainer,
          colors.onWarningContainer,
        ),
        ChangeType.transfer ||
        ChangeType.statusChange ||
        ChangeType.positionChange => (
          colors.primaryContainer,
          colors.onPrimaryContainer,
        ),
        ChangeType.other || ChangeType.unknown => (
          colors.secondaryContainer,
          colors.onSecondaryContainer,
        ),
      };
}
