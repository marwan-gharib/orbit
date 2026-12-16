import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';

/// A performance appraisal. [rating] is 1 to 5, or null when not rated. The
/// names are filled in by the use case when they can be resolved.
final class AppraisalEntity extends Equatable {
  const AppraisalEntity({
    required this.id,
    required this.employeeId,
    this.reviewerId,
    required this.periodStart,
    required this.periodEnd,
    required this.employeeFeedback,
    required this.managerFeedback,
    this.rating,
    required this.status,
    required this.goals,
    required this.createdAt,
    this.employeeName,
    this.reviewerName,
  });

  final int id;
  final int employeeId;
  final int? reviewerId;
  final DateTime periodStart;
  final DateTime periodEnd;
  final String employeeFeedback;
  final String managerFeedback;
  final int? rating;
  final AppraisalStatus status;
  final String goals;
  final DateTime createdAt;
  final String? employeeName;
  final String? reviewerName;

  AppraisalEntity copyWith({String? employeeName, String? reviewerName}) =>
      AppraisalEntity(
        id: id,
        employeeId: employeeId,
        reviewerId: reviewerId,
        periodStart: periodStart,
        periodEnd: periodEnd,
        employeeFeedback: employeeFeedback,
        managerFeedback: managerFeedback,
        rating: rating,
        status: status,
        goals: goals,
        createdAt: createdAt,
        employeeName: employeeName ?? this.employeeName,
        reviewerName: reviewerName ?? this.reviewerName,
      );

  @override
  List<Object?> get props => [
    id,
    employeeId,
    reviewerId,
    periodStart,
    periodEnd,
    employeeFeedback,
    managerFeedback,
    rating,
    status,
    goals,
    createdAt,
    employeeName,
    reviewerName,
  ];
}
