import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/domain/usecases/get_hr_dashboard_usecase.dart';
import 'package:orbit/features/hr_dashboard/presentation/cubits/hr_dashboard/hr_dashboard_state.dart';

/// Loads the dashboard. A newer request always wins (STATE-6). Changing the
/// filter or refreshing keeps the figures on screen; a failed reload leaves
/// them as they were (with the failure attached) and restores the filter
/// that matches what is shown.
class HrDashboardCubit extends Cubit<HrDashboardState> {
  HrDashboardCubit(this._getDashboard) : super(const HrDashboardLoading());

  final GetHrDashboardUseCase _getDashboard;
  DashboardFilter _filter = const DashboardFilter();
  int _requestSeq = 0;

  DashboardFilter get filter => _filter;

  /// First load, or a retry after a full-screen error.
  Future<void> load() async {
    emit(const HrDashboardLoading());
    await _fetch(_filter);
  }

  /// Applies [filter] and reloads.
  Future<void> applyFilter(DashboardFilter filter) {
    if (filter == _filter && state is HrDashboardSuccess) return refresh();
    return _reload(filter);
  }

  /// Reloads with the current filter (pull to refresh).
  Future<void> refresh() => _reload(_filter);

  Future<void> _reload(DashboardFilter filter) async {
    final current = state;
    if (current is HrDashboardSuccess) {
      emit(
        HrDashboardSuccess(
          current.overview,
          current.filter,
          isRefreshing: true,
        ),
      );
    } else {
      emit(const HrDashboardLoading());
    }
    await _fetch(filter);
  }

  Future<void> _fetch(DashboardFilter filter) async {
    final seq = ++_requestSeq;
    final shown = state;
    final result = await _getDashboard(filter);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) {
        if (shown is HrDashboardSuccess) {
          _filter = shown.filter;
          emit(
            HrDashboardSuccess(
              shown.overview,
              shown.filter,
              refreshFailure: failure,
            ),
          );
        } else {
          emit(HrDashboardError(failure));
        }
      },
      (overview) {
        _filter = filter;
        emit(HrDashboardSuccess(overview, filter));
      },
    );
  }
}
