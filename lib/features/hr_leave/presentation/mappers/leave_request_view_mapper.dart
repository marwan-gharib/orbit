import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';
import 'package:orbit/features/hr_leave/presentation/mappers/leave_request_labels.dart';
import 'package:orbit/features/hr_leave/presentation/view_models/leave_request_view_model.dart';

/// Turns a [LeaveRequestEntity] into the [LeaveRequestViewModel] shown.
abstract final class LeaveRequestViewMapper {
  static LeaveRequestViewModel map(LeaveRequestEntity e, Translations t) {
    final l = t.hr.leave;
    final common = t.hr.common;
    return LeaveRequestViewModel(
      id: e.id,
      employeeId: e.employeeId,
      employeeName: e.employeeFullName.isEmpty
          ? common.employeeFallback(id: e.employeeId)
          : e.employeeFullName,
      typeName: _orNotProvided(e.leaveTypeName, t),
      typeCode: _orNotProvided(e.leaveTypeCode, t),
      periodLabel: e.dateFrom == e.dateTo
          ? Formatters.crmDate(e.dateFrom)
          : l.period(
              start: Formatters.crmDate(e.dateFrom),
              end: Formatters.crmDate(e.dateTo),
            ),
      amountLabel: e.unit == LeaveUnit.hours
          ? l.hoursCount(n: _whole(e.requestedAmount))
          : l.daysCount(n: _whole(e.requestedAmount)),
      statusLabel: LeaveRequestLabels.status(e.status, t),
      statusTone: LeaveRequestLabels.statusTone(e.status),
      approverName: _orNotProvided(e.approverFullName, t),
      employeeComment: _orNotProvided(e.employeeComment, t),
      reviewerComment: _orNotProvided(e.reviewerComment, t),
      createdLabel: Formatters.crmDate(e.createdAt.toLocal()),
      updatedLabel: Formatters.crmDate(e.updatedAt.toLocal()),
    );
  }

  static String _orNotProvided(String value, Translations t) =>
      value.trim().isEmpty ? t.hr.common.notProvided : value.trim();

  /// A whole number when there is no fraction, so "2" not "2.0".
  static num _whole(num value) =>
      value == value.roundToDouble() ? value.round() : value;
}
