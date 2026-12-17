import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:orbit/features/hr_public_holidays/domain/usecases/get_public_holiday_usecase.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/public_holiday_details/public_holiday_details_state.dart';

class PublicHolidayDetailsCubit extends Cubit<PublicHolidayDetailsState> {
  PublicHolidayDetailsCubit(this._getPublicHoliday)
    : super(const PublicHolidayDetailsLoading());

  final GetPublicHolidayUseCase _getPublicHoliday;
  int _requestSeq = 0;

  Future<void> load(int publicHolidayId) async {
    final seq = ++_requestSeq;
    emit(const PublicHolidayDetailsLoading());
    final result = await _getPublicHoliday(publicHolidayId);
    if (isClosed || seq != _requestSeq) return;
    result.fold(
      (failure) => emit(PublicHolidayDetailsError(failure)),
      (publicHoliday) => emit(PublicHolidayDetailsSuccess(publicHoliday)),
    );
  }
}
