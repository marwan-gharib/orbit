import 'package:equatable/equatable.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_bucket_entity.dart';

final class DashboardDepartmentHeadcountEntity extends Equatable {
  const DashboardDepartmentHeadcountEntity({
    required this.total,
    required this.items,
  });

  final int total;
  final List<DashboardBucketEntity> items;

  @override
  List<Object?> get props => [total, items];
}
