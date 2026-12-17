import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';
import 'package:orbit/features/hr_public_holidays/domain/usecases/get_holidays_for_year_usecase.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/holidays_year/holidays_year_state.dart';

class HolidaysYearCubit extends Cubit<HolidaysYearState> {
  HolidaysYearCubit(this._useCase) : super(const HolidaysYearInitial());

  final GetHolidaysForYearUseCase _useCase;
  int _requestSeq = 0;

  Future<void> load(HolidaysYearFilter filter) async {
    final seq = ++_requestSeq;
    emit(const HolidaysYearLoading());
    final result = await _useCase(filter);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(HolidaysYearError(failure)),
      (holidays) => emit(
        holidays.isEmpty
            ? const HolidaysYearEmpty()
            : HolidaysYearSuccess(holidays),
      ),
    );
  }
}
