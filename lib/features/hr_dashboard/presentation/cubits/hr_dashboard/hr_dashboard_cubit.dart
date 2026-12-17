import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_dashboard/domain/params/dashboard_filter.dart';
import 'package:orbit/features/hr_dashboard/domain/usecases/get_hr_dashboard_usecase.dart';
import 'package:orbit/features/hr_dashboard/presentation/cubits/hr_dashboard/hr_dashboard_state.dart';

/// Loads the dashboard; a newer request always wins (STATE-6).
class HrDashboardCubit extends Cubit<HrDashboardState> {
  HrDashboardCubit(this._getDashboard) : super(const HrDashboardLoading());

  final GetHrDashboardUseCase _getDashboard;
  DashboardFilter _filter = const DashboardFilter();
  int _requestSeq = 0;

  DashboardFilter get filter => _filter;

  Future<void> load([DashboardFilter? filter]) async {
    if (filter != null) _filter = filter;
    emit(const HrDashboardLoading());
    await _fetch();
  }

  /// Reloads while the current overview stays on screen.
  Future<void> refresh() async {
    if (state is! HrDashboardSuccess) emit(const HrDashboardLoading());
    await _fetch();
  }

  Future<void> _fetch() async {
    final seq = ++_requestSeq;
    final result = await _getDashboard(_filter);
    if (isClosed || seq != _requestSeq) return;
    final current = state;
    result.fold(
      (failure) => emit(
        current is HrDashboardSuccess
            ? HrDashboardSuccess(current.overview, refreshFailure: failure)
            : HrDashboardError(failure),
      ),
      (overview) => emit(HrDashboardSuccess(overview)),
    );
  }
}
