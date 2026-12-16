/// Wire field names of leave (ARCH-10). Names already in `ApiKeys` or
/// `HrApiKeys` are reused from there.
abstract final class HrLeaveApiKeys {
  static const String leaveIdKey = 'leave_id';
  static const String leaveTypeIdKey = 'leave_type_id';
  static const String leaveTypeNameKey = 'leave_type__name';
  static const String leaveTypeCodeKey = 'leave_type__code';
  static const String leaveTypeUnitKey = 'leave_type__unit';
  static const String requestedAmountKey = 'requested_amount';
  static const String approverIdKey = 'approver_id';
  static const String approverFirstNameKey = 'approver__first_name';
  static const String approverLastNameKey = 'approver__last_name';
  static const String employeeCommentKey = 'employee_comment';
  static const String reviewerCommentKey = 'reviewer_comment';
  static const String mineKey = 'mine';
  static const String toReviewKey = 'to_review';
  static const String leaveRequestKey = 'leave_request';
  static const String unitKey = 'unit';
  static const String requiresAllocationKey = 'requires_allocation';
  static const String requiresApprovalKey = 'requires_approval';
  static const String isActiveKey = 'is_active';
  static const String allocatedKey = 'allocated';
  static const String usedKey = 'used';
  static const String pendingKey = 'pending';
  static const String remainingKey = 'remaining';
  static const String validFromKey = 'valid_from';
  static const String validToKey = 'valid_to';
  static const String countedDaysKey = 'counted_days';
  static const String weekendDaysKey = 'weekend_days';
  static const String holidayDaysKey = 'holiday_days';
  static const String balanceRemainingKey = 'balance_remaining';
  static const String enoughBalanceKey = 'enough_balance';
  static const String overlapsKey = 'overlaps';
  static const String includeInactiveKey = 'include_inactive';
  static const String leaveTypesKey = 'leave_types';
  static const String balancesKey = 'balances';
}
