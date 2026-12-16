import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';

/// Active filters of the appraisals list; an unset field means "no
/// filter on it".
final class AppraisalsFilter extends Equatable {
  const AppraisalsFilter({
    this.appraisalId,
    this.employeeId,
    this.reviewerId,
    this.periodStart,
    this.periodEnd,
    this.status,
    this.rating,
  });

  final int? appraisalId;
  final int? employeeId;
  final int? reviewerId;
  final DateTime? periodStart;
  final DateTime? periodEnd;
  final AppraisalStatus? status;
  final int? rating;

  /// A copy where each field passed as a function takes the function's value;
  /// returning `null` clears the field and omitting it keeps the current one.
  AppraisalsFilter copyWith({
    int? Function()? appraisalId,
    int? Function()? employeeId,
    int? Function()? reviewerId,
    DateTime? Function()? periodStart,
    DateTime? Function()? periodEnd,
    AppraisalStatus? Function()? status,
    int? Function()? rating,
  }) => AppraisalsFilter(
    appraisalId: appraisalId != null ? appraisalId() : this.appraisalId,
    employeeId: employeeId != null ? employeeId() : this.employeeId,
    reviewerId: reviewerId != null ? reviewerId() : this.reviewerId,
    periodStart: periodStart != null ? periodStart() : this.periodStart,
    periodEnd: periodEnd != null ? periodEnd() : this.periodEnd,
    status: status != null ? status() : this.status,
    rating: rating != null ? rating() : this.rating,
  );

  @override
  List<Object?> get props => [
    appraisalId,
    employeeId,
    reviewerId,
    periodStart,
    periodEnd,
    status,
    rating,
  ];
}
