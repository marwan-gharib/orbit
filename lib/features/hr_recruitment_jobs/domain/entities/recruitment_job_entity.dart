import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/entities/recruitment_job_enums.dart';

/// A recruitment job opening.
final class RecruitmentJobEntity extends Equatable {
  const RecruitmentJobEntity({
    required this.id,
    required this.title,
    this.departmentId,
    required this.departmentName,
    this.positionId,
    required this.positionTitle,
    required this.openings,
    this.recruiterId,
    required this.recruiterFirstName,
    required this.recruiterLastName,
    required this.status,
    this.openedAt,
    this.closedAt,
    required this.description,
    required this.createdAt,
    required this.applicantsCount,
  });

  final int id;
  final String title;
  final int? departmentId;
  final String departmentName;
  final int? positionId;
  final String positionTitle;
  final int openings;
  final int? recruiterId;
  final String recruiterFirstName;
  final String recruiterLastName;
  final RecruitmentJobStatus status;
  final DateTime? openedAt;
  final DateTime? closedAt;
  final String description;
  final DateTime createdAt;
  final int applicantsCount;

  String get recruiterFullName =>
      '$recruiterFirstName $recruiterLastName'.trim();

  @override
  List<Object?> get props => [
    id,
    title,
    departmentId,
    departmentName,
    positionId,
    positionTitle,
    openings,
    recruiterId,
    recruiterFirstName,
    recruiterLastName,
    status,
    openedAt,
    closedAt,
    description,
    createdAt,
    applicantsCount,
  ];
}
