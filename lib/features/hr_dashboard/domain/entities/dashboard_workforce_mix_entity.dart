import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_bucket_entity.dart';

final class DashboardWorkforceMixEntity extends Equatable {
  const DashboardWorkforceMixEntity({
    required this.total,
    required this.employmentType,
    required this.gender,
    required this.status,
    required this.branch,
  });

  final int total;
  final List<DashboardBucketEntity> employmentType;
  final List<DashboardBucketEntity> gender;
  final List<DashboardBucketEntity> status;
  final List<DashboardBucketEntity> branch;

  @override
  List<Object?> get props => [total, employmentType, gender, status, branch];
}
