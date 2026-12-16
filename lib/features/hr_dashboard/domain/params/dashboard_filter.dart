import 'package:equatable/equatable.dart';

/// Dashboard options; an unset field uses the server default (12 months, 6
/// working days, every branch, today, EGP).
final class DashboardFilter extends Equatable {
  const DashboardFilter({
    this.rangeMonths,
    this.days,
    this.branchId,
    this.date,
    this.currency,
  });

  final int? rangeMonths;
  final int? days;
  final int? branchId;
  final DateTime? date;
  final String? currency;

  @override
  List<Object?> get props => [rangeMonths, days, branchId, date, currency];
}
