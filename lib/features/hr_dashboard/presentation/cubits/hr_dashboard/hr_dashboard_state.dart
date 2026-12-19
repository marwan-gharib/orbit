import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';

sealed class HrDashboardState extends Equatable {
  const HrDashboardState();

  @override
  List<Object?> get props => const [];
}

final class HrDashboardLoading extends HrDashboardState {
  const HrDashboardLoading();
}

/// [isRefreshing] is true while a reload runs and [overview] (for [filter])
/// is still on screen. [refreshFailure] is set when a reload failed and the
/// previous overview stays shown.
final class HrDashboardSuccess extends HrDashboardState {
  const HrDashboardSuccess(
    this.overview,
    this.filter, {
    this.isRefreshing = false,
    this.refreshFailure,
  });

  final DashboardOverviewEntity overview;
  final DashboardFilter filter;
  final bool isRefreshing;
  final Failure? refreshFailure;

  @override
  List<Object?> get props => [overview, filter, isRefreshing, refreshFailure];
}

final class HrDashboardError extends HrDashboardState {
  const HrDashboardError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
