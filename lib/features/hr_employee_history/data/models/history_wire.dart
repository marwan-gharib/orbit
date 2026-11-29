import 'package:orbit/core/constants/hr_wire_values.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/change_type.dart';

/// Maps the backend's enum values to domain enums and back. Unrecognized
/// values become `unknown`; `unknown` is never sent as a filter.
abstract final class HistoryWire {
  static ChangeType changeType(String? raw) =>
      switch (raw?.trim().toLowerCase()) {
        HrWireValues.changePromotion => ChangeType.promotion,
        HrWireValues.changeTransfer => ChangeType.transfer,
        HrWireValues.changeSalaryChange => ChangeType.salaryChange,
        HrWireValues.changeStatusChange => ChangeType.statusChange,
        HrWireValues.changePositionChange => ChangeType.positionChange,
        HrWireValues.changeOther => ChangeType.other,
        _ => ChangeType.unknown,
      };

  static String? changeTypeToWire(ChangeType? value) => switch (value) {
    ChangeType.promotion => HrWireValues.changePromotion,
    ChangeType.transfer => HrWireValues.changeTransfer,
    ChangeType.salaryChange => HrWireValues.changeSalaryChange,
    ChangeType.statusChange => HrWireValues.changeStatusChange,
    ChangeType.positionChange => HrWireValues.changePositionChange,
    ChangeType.other => HrWireValues.changeOther,
    ChangeType.unknown || null => null,
  };
}
