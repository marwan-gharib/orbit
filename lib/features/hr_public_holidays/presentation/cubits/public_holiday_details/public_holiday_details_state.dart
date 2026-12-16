import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';

sealed class PublicHolidayDetailsState extends Equatable {
  const PublicHolidayDetailsState();

  @override
  List<Object?> get props => const [];
}

final class PublicHolidayDetailsLoading extends PublicHolidayDetailsState {
  const PublicHolidayDetailsLoading();
}

final class PublicHolidayDetailsSuccess extends PublicHolidayDetailsState {
  const PublicHolidayDetailsSuccess(this.publicHoliday);

  final PublicHolidayEntity publicHoliday;

  @override
  List<Object?> get props => [publicHoliday];
}

final class PublicHolidayDetailsError extends PublicHolidayDetailsState {
  const PublicHolidayDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
