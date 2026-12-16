import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_bucket_entity.dart';

final class DashboardHiringPipelineEntity extends Equatable {
  const DashboardHiringPipelineEntity({
    required this.openJobs,
    required this.openPositions,
    required this.candidates,
    required this.stages,
  });

  final int openJobs;
  final int openPositions;
  final int candidates;
  final List<DashboardBucketEntity> stages;

  @override
  List<Object?> get props => [openJobs, openPositions, candidates, stages];
}
