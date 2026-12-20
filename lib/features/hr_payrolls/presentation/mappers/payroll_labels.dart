import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';

/// Localized text and badge tone of the payrolls enums.
abstract final class PayrollLabels {
  static String status(PayrollStatus value, Translations t) {
    final l = t.hr.payrolls.status;
    return switch (value) {
      PayrollStatus.draft => l.draft,
      PayrollStatus.approved => l.approved,
      PayrollStatus.paid => l.paid,
      PayrollStatus.cancelled => l.cancelled,
      PayrollStatus.unknown => l.unknown,
    };
  }

  static AppStatus statusTone(PayrollStatus value) => switch (value) {
    PayrollStatus.draft => AppStatus.info,
    PayrollStatus.approved => AppStatus.warning,
    PayrollStatus.paid => AppStatus.success,
    PayrollStatus.cancelled => AppStatus.error,
    PayrollStatus.unknown => AppStatus.neutral,
  };
}
