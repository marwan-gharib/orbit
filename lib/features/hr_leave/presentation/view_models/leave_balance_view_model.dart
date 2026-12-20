/// What a leave balance card shows: display-ready text and bar shares.
final class LeaveBalanceViewModel {
  const LeaveBalanceViewModel({
    required this.name,
    required this.code,
    required this.allocatedLabel,
    required this.usedLabel,
    required this.pendingLabel,
    required this.remainingLabel,
    required this.validityLabel,
    required this.usedShare,
    required this.pendingShare,
    required this.hasLimit,
  });

  final String name;
  final String code;
  final String allocatedLabel;
  final String usedLabel;
  final String pendingLabel;
  final String remainingLabel;

  /// "Valid 1 Jan 2026 – 31 Dec 2026", or empty when the balance has no dates.
  final String validityLabel;

  /// Shares (0..1) of the allocation already used and waiting for approval;
  /// both are 0 when there is no allocation.
  final double usedShare;
  final double pendingShare;

  /// False for a leave type without an allocation (no bar is drawn).
  final bool hasLimit;
}
