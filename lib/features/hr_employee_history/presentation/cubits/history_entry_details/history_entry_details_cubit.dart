import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_employee_history/domain/usecases/get_history_entry_usecase.dart';
import 'package:orbit/features/hr_employee_history/presentation/cubits/history_entry_details/history_entry_details_state.dart';

class HistoryEntryDetailsCubit extends Cubit<HistoryEntryDetailsState> {
  HistoryEntryDetailsCubit(this._getHistoryEntry)
    : super(const HistoryEntryDetailsLoading());

  final GetHistoryEntryUseCase _getHistoryEntry;

  Future<void> load(int historyId) async {
    emit(const HistoryEntryDetailsLoading());
    final result = await _getHistoryEntry(historyId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(HistoryEntryDetailsError(failure)),
      (entry) => emit(HistoryEntryDetailsSuccess(entry)),
    );
  }
}
