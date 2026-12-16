import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';

sealed class HrDashboardState extends Equatable {
  const HrDashboardState();

  @override
  List<Object?> get props => const [];
}

final class HrDashboardLoading extends HrDashboardState {
  const HrDashboardLoading();
}

/// [refreshFailure] is set when a reload failed and [overview] is the previous
/// one, still shown.
final class HrDashboardSuccess extends HrDashboardState {
  const HrDashboardSuccess(this.overview, {this.refreshFailure});

  final DashboardOverviewEntity overview;
  final Failure? refreshFailure;

  @override
  List<Object?> get props => [overview, refreshFailure];
}

final class HrDashboardError extends HrDashboardState {
  const HrDashboardError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
