import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_balance_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';
import 'package:orbit/features/hr_leave/presentation/view_models/leave_balance_view_model.dart';

/// Turns a [LeaveBalanceEntity] into the [LeaveBalanceViewModel] shown.
abstract final class LeaveBalanceViewMapper {
  static LeaveBalanceViewModel map(LeaveBalanceEntity b, Translations t) {
    final l = t.hr.leave;
    final unit = b.unit == LeaveUnit.hours
        ? l.balances.unitHours
        : l.balances.unitDays;
    String amount(num value) =>
        l.balances.amount(value: Formatters.compact(value), unit: unit);
    final allocated = b.allocated;
    final hasLimit = allocated != null && allocated > 0;
    double share(num part) =>
        hasLimit ? (part / allocated).clamp(0.0, 1.0).toDouble() : 0;
    final from = b.validFrom;
    final to = b.validTo;

    return LeaveBalanceViewModel(
      name: b.name,
      code: b.code,
      allocatedLabel: allocated == null
          ? l.balances.noLimit
          : amount(allocated),
      usedLabel: amount(b.used),
      pendingLabel: amount(b.pending),
      remainingLabel: b.remaining == null
          ? l.balances.noLimit
          : amount(b.remaining!),
      validityLabel: from == null || to == null
          ? ''
          : l.balances.validity(
              from: Formatters.crmDate(from),
              to: Formatters.crmDate(to),
            ),
      usedShare: share(b.used),
      pendingShare: share(b.pending),
      hasLimit: hasLimit,
    );
  }
}
